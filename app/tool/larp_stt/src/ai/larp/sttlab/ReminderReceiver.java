package ai.larp.sttlab;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

import java.io.IOException;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;

public final class ReminderReceiver extends BroadcastReceiver {
    static final ExecutorService work = Executors.newSingleThreadExecutor();

    @Override
    public void onReceive(Context context, Intent intent) {
        boolean bootCompleted = Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction());
        if (!bootCompleted && !ReminderEffects.ACTION_DUE.equals(intent.getAction())) return;
        String audio = intent.getData() == null ? null : intent.getData().getLastPathSegment();
        if (!bootCompleted && (audio == null || !audio.matches("[a-f0-9]{64}"))) return;
        PendingResult pending = goAsync();
        Context app = context.getApplicationContext();
        work.execute(() -> {
            try {
                ReminderLedger ledger = new ReminderEffects(app).ledger();
                long now = System.currentTimeMillis();
                if (bootCompleted) ledger.restoreAfterBoot(now);
                else ledger.fire(audio, now);
            } catch (IOException failure) {
                android.util.Log.w("LarpReminder", "Could not reconcile all approved reminders");
            } finally {
                pending.finish();
            }
        });
    }
}
