package com.friend.ios.reminders;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.util.Log;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

import static com.friend.ios.reminders.ReminderReconciler.Trigger;

/** Reads approved reminders from Flutter's SQLite store, including when Flutter is stopped. */
public final class LocalReminderReceiver extends BroadcastReceiver {
    private static final ExecutorService WORK = Executors.newSingleThreadExecutor();
    private static final String ADAPTER = "reminder";
    private static final String ACTION_RECONCILE = "ai.larp.reminders.RECONCILE";

    @Override
    public void onReceive(Context context, Intent intent) {
        boolean boot = Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction());
        boolean refresh = ACTION_RECONCILE.equals(intent.getAction());
        if (!boot && !refresh && !AndroidReminderEffects.ACTION_DUE.equals(intent.getAction())) return;
        String effectId = intent.getData() == null ? null : intent.getData().getLastPathSegment();
        if (!boot && !refresh && (effectId == null || !effectId.matches("[a-f0-9]{64}"))) return;
        PendingResult pending = goAsync();
        Trigger trigger = boot ? Trigger.BOOT : refresh ? Trigger.APP : Trigger.ALARM;
        dispatch(context, trigger == Trigger.ALARM ? effectId : null, trigger, ok -> {
            if (refresh) pending.setResultCode(ok ? Activity.RESULT_OK : Activity.RESULT_CANCELED);
            pending.finish();
        });
    }

    /** Reconcile in the receiver process, where SQLite can lock against Flutter's native connection. */
    public static void requestReconcile(Context context, Consumer<Boolean> finished) {
        Context app = context.getApplicationContext();
        Intent request = new Intent(app, LocalReminderReceiver.class).setAction(ACTION_RECONCILE);
        app.sendOrderedBroadcast(request, null, new BroadcastReceiver() {
            @Override
            public void onReceive(Context ignored, Intent result) {
                finished.accept(getResultCode() == Activity.RESULT_OK);
            }
        }, null, Activity.RESULT_CANCELED, null, null);
    }

    private static void dispatch(Context context, String firedId, Trigger trigger, Consumer<Boolean> finished) {
        Context app = context.getApplicationContext();
        WORK.execute(() -> {
            boolean ok = false;
            try {
                reconcileStore(app, firedId, trigger);
                ok = true;
            } catch (SQLiteException failure) {
                Log.w("LarpReminder", "Could not reconcile the reminder store");
            } finally {
                finished.accept(ok);
            }
        });
    }

    private static void reconcileStore(Context app, String firedId, Trigger trigger) {
        // Android path_provider's application-support directory is Context.getFilesDir().
        File dbFile = new File(app.getFilesDir(), "larp/larp.db");
        if (!dbFile.isFile()) return;

        try (SQLiteDatabase db = SQLiteDatabase.openDatabase(dbFile.getPath(), null,
                SQLiteDatabase.OPEN_READWRITE | SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING)) {
            // Do not open the store as a side effect of a boot before Dart has initialized it.
            if (!tableExists(db)) return;
            AndroidReminderEffects effects = new AndroidReminderEffects(app, LocalReminderReceiver.class,
                    "Larp reminders", id -> readContent(db, id));
            if (firedId != null) {
                reconcileRow(db, effects, firedId, trigger);
            } else {
                effects.cancelOrphanedNotifications(id -> hasEffect(db, id));
                for (String id : liveIds(db)) reconcileRow(db, effects, id, trigger);
            }
        }
    }

    private static boolean tableExists(SQLiteDatabase db) {
        try (Cursor result = db.rawQuery("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'effect'", null)) {
            return result.moveToFirst();
        }
    }

    private static boolean hasEffect(SQLiteDatabase db, String id) {
        try (Cursor row = db.query("effect", new String[]{"id"},
                "id = ? AND adapter = ?", new String[]{id, ADAPTER}, null, null, null)) {
            return row.moveToFirst();
        }
    }

    private static List<String> liveIds(SQLiteDatabase db) {
        List<String> ids = new ArrayList<>();
        try (Cursor result = db.query("effect", new String[]{"id"},
                "adapter = ? AND status IN ('approved', 'scheduled')", new String[]{ADAPTER},
                null, null, null)) {
            while (result.moveToNext()) ids.add(result.getString(0));
        }
        return ids;
    }

    private static void reconcileRow(SQLiteDatabase db, AndroidReminderEffects effects, String id, Trigger trigger) {
        if (!id.matches("[a-f0-9]{64}")) return;
        db.beginTransactionNonExclusive();
        try {
            try (Cursor row = db.query("effect", new String[]{"status", "request_payload"},
                    "id = ? AND adapter = ?", new String[]{id, ADAPTER}, null, null, null)) {
                if (row.moveToFirst()) {
                    String status = row.getString(0);
                    if ("approved".equals(status) || "scheduled".equals(status)) {
                        JSONObject request = parseRequest(row.getString(1));
                        long due = request == null ? 0 : request.optLong("due_at_utc_ms", 0);
                        ReminderReconciler.State next = due <= 0
                                ? ReminderReconciler.State.FAILED
                                : ReminderReconciler.reconcile(id, due,
                                        ReminderReconciler.State.valueOf(status.toUpperCase(Locale.ROOT)),
                                        System.currentTimeMillis(), trigger, effects);
                        String nextStatus = next.name().toLowerCase(Locale.ROOT);
                        if (!status.equals(nextStatus)) {
                            ContentValues values = new ContentValues();
                            values.put("status", nextStatus);
                            if (next == ReminderReconciler.State.NOTIFIED) {
                                values.put("confirmed_at", System.currentTimeMillis());
                            }
                            db.update("effect", values, "id = ? AND adapter = ?", new String[]{id, ADAPTER});
                        }
                    }
                } else if (trigger == Trigger.ALARM) {
                    // The source was deleted while the alarm was pending.
                    effects.cancel(id);
                }
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    private static AndroidReminderEffects.Content readContent(SQLiteDatabase db, String id) {
        try (Cursor row = db.query("effect", new String[]{"request_payload"},
                "id = ? AND adapter = ?", new String[]{id, ADAPTER}, null, null, null)) {
            if (!row.moveToFirst()) return null;
            JSONObject request = parseRequest(row.getString(0));
            if (request == null) return null;
            String title = request.optString("title");
            String action = request.optString("action");
            return title.isEmpty() || action.isEmpty() ? null : new AndroidReminderEffects.Content(title, action);
        }
    }

    private static JSONObject parseRequest(String request) {
        try {
            return new JSONObject(request);
        } catch (JSONException invalid) {
            return null;
        }
    }
}
