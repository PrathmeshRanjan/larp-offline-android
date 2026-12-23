package ai.larp.sttlab;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.text.InputType;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.time.DateTimeException;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.time.format.ResolverStyle;
import java.util.List;
import java.util.Locale;

/** Shows the structured proposal for review. It never runs the language model; that happens on the activity's job thread. */
final class ReminderReview {
    private static final DateTimeFormatter CLOCK = DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm:ss", Locale.ROOT)
            .withResolverStyle(ResolverStyle.STRICT);
    private final Activity activity;
    private final ReminderEffects effects;

    ReminderReview(Activity activity) {
        this.activity = activity;
        effects = new ReminderEffects(activity);
    }

    void reconcile() {
        ReminderReceiver.work.execute(() -> {
            try {
                effects.ledger().reconcile(System.currentTimeMillis());
            } catch (IOException failure) {
                onScreen(() -> message(R.string.reminder_storage_error));
            }
        });
    }

    void open(ReplayStore.Result result, StructureStore.Record structure) {
        ReminderReceiver.work.execute(() -> {
            try {
                ReminderLedger.Entry existing = effects.ledger().decision(result.audio);
                if (existing != null) {
                    onScreen(() -> showDecision(existing));
                    return;
                }
                if (structure == null) {
                    onScreen(() -> message(R.string.reminder_structuring));
                } else if (structure.pending()) {
                    onScreen(() -> message(activity.getString(R.string.reminder_pending_structure,
                            activity.getString(pendingReason(structure.reason)))));
                } else if (structure.proposal() == null) {
                    onScreen(() -> message(activity.getString(R.string.reminder_abstained,
                            activity.getString(abstainReason(structure.reason)))));
                } else {
                    ReminderProposal proposal = structure.proposal();
                    onScreen(() -> review(proposal));
                }
            } catch (IOException failure) {
                onScreen(() -> message(R.string.reminder_storage_error));
            }
        });
    }

    static int pendingReason(String reason) {
        switch (reason) {
            case "missing": return R.string.structure_missing;
            case "timeout": return R.string.timeout;
            case "interrupted": return R.string.interrupted;
            case "invalid_output": return R.string.structure_invalid;
            default: return R.string.model_error;
        }
    }

    static int abstainReason(String reason) {
        switch (reason) {
            case "not_reminder": return R.string.reason_not_reminder;
            case "owner_other": return R.string.reason_owner_other;
            case "owner_unknown": return R.string.reason_owner_unknown;
            case "time_unknown": return R.string.reason_time_unknown;
            case "low_confidence": return R.string.reason_low_confidence;
            case "quote_mismatch": return R.string.reason_quote_mismatch;
            case "bounds": return R.string.reason_bounds;
            case "time_past": return R.string.reason_time_past;
            case "bad_time": return R.string.reason_bad_time;
            default: return R.string.reason_no_capture;
        }
    }

    private void review(ReminderProposal proposal) {
        ZoneId zone = ZoneId.systemDefault();
        LinearLayout form = new LinearLayout(activity);
        form.setOrientation(LinearLayout.VERTICAL);
        int margin = Math.round(20 * activity.getResources().getDisplayMetrics().density);
        form.setPadding(margin, 0, margin, 0);
        TextView description = new TextView(activity);
        description.setText(activity.getString(R.string.reminder_review_details, proposal.quote, proposal.action, zone.getId()));
        form.addView(description);

        EditText time = new EditText(activity);
        time.setSingleLine(true);
        time.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        time.setContentDescription(activity.getString(R.string.reminder_time_label));
        time.setText(format(proposal.suggestedAt, zone));
        time.setSelectAllOnFocus(true);
        form.addView(time);

        AlertDialog dialog = new AlertDialog.Builder(activity).setTitle(proposal.title)
                .setView(form).setPositiveButton(R.string.reminder_approve, null)
                .setNegativeButton(R.string.reminder_decline, (ignored, button) ->
                        dispatch(() -> effects.ledger().decline(proposal)))
                .setNeutralButton(android.R.string.cancel, null).create();
        dialog.setOnShowListener(ignored -> dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
            long due;
            try {
                LocalDateTime local = LocalDateTime.parse(time.getText().toString().trim(), CLOCK);
                List<ZoneOffset> offsets = zone.getRules().getValidOffsets(local);
                if (offsets.size() != 1) throw new DateTimeException("Ambiguous local time");
                due = local.toInstant(offsets.get(0)).toEpochMilli();
            } catch (DateTimeException invalid) {
                time.setError(activity.getString(R.string.reminder_bad_time));
                return;
            }
            if (due <= System.currentTimeMillis()) {
                time.setError(activity.getString(R.string.reminder_past));
                return;
            }
            if (!requestPrerequisites()) return;
            dialog.dismiss();
            dispatch(() -> effects.ledger().approve(proposal, due, zone.getId(), System.currentTimeMillis()));
        }));
        dialog.show();
    }

    private boolean requestPrerequisites() {
        if (Build.VERSION.SDK_INT >= 33 && activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                != PackageManager.PERMISSION_GRANTED) {
            activity.requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 3);
            return false;
        }
        if (!effects.canNotify()) {
            Toast.makeText(activity, R.string.reminder_notifications_required, Toast.LENGTH_LONG).show();
            return false;
        }
        if (!effects.canSchedule()) {
            Toast.makeText(activity, R.string.reminder_exact_required, Toast.LENGTH_LONG).show();
            activity.startActivity(new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,
                    Uri.parse("package:" + activity.getPackageName())));
            return false;
        }
        return true;
    }

    private void dispatch(Decision decision) {
        ReminderReceiver.work.execute(() -> {
            try {
                ReminderLedger.Entry entry = decision.apply();
                onScreen(() -> showDecision(entry));
            } catch (IllegalArgumentException expired) {
                onScreen(() -> message(R.string.reminder_past));
            } catch (IOException failure) {
                onScreen(() -> message(R.string.reminder_storage_error));
            }
        });
    }

    private interface Decision {
        ReminderLedger.Entry apply() throws IOException;
    }

    private void showDecision(ReminderLedger.Entry entry) {
        int text;
        switch (entry.state) {
            case SCHEDULED: text = R.string.reminder_scheduled; break;
            case NOTIFIED: text = R.string.reminder_notified; break;
            case MISSED: text = R.string.reminder_missed; break;
            case APPROVED: text = R.string.reminder_pending; break;
            default: text = R.string.reminder_declined; break;
        }
        String time = entry.due == 0 ? "" : format(entry.due, ZoneId.of(entry.approvedZone));
        String title = entry.proposal.title.isEmpty() ? activity.getString(R.string.reminder_dialog_title) : entry.proposal.title;
        new AlertDialog.Builder(activity).setTitle(title)
                .setMessage(activity.getString(text, time)).setPositiveButton(android.R.string.ok, null).show();
    }

    private void message(int text) {
        message(activity.getString(text));
    }

    private void message(String text) {
        new AlertDialog.Builder(activity).setTitle(R.string.reminder_dialog_title)
                .setMessage(text).setPositiveButton(android.R.string.ok, null).show();
    }

    private static String format(long epochMillis, ZoneId zone) {
        return CLOCK.format(Instant.ofEpochMilli(epochMillis).atZone(zone));
    }

    private void onScreen(Runnable action) {
        activity.runOnUiThread(() -> {
            if (!activity.isDestroyed() && !activity.isFinishing()) action.run();
        });
    }
}
