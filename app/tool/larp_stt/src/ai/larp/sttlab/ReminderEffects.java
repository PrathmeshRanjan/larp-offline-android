package ai.larp.sttlab;

import android.Manifest;
import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.service.notification.StatusBarNotification;

import java.io.IOException;

final class ReminderEffects implements ReminderLedger.Effects {
    static final String ACTION_DUE = "ai.larp.sttlab.REMINDER_DUE";
    private static final String CHANNEL = "approved_reminders";
    private static final int NOTIFICATION_ID = 1;
    private final Context context;
    private final AlarmManager alarms;
    private final NotificationManager notifications;

    ReminderEffects(Context context) {
        this.context = context.getApplicationContext();
        alarms = context.getSystemService(AlarmManager.class);
        notifications = context.getSystemService(NotificationManager.class);
        notifications.createNotificationChannel(new NotificationChannel(CHANNEL,
                context.getString(R.string.reminder_channel), NotificationManager.IMPORTANCE_DEFAULT));
    }

    ReminderLedger ledger() throws IOException {
        return new ReminderLedger(context.getNoBackupFilesDir().toPath().resolve("reminders"), this);
    }

    boolean canNotify() {
        return (Build.VERSION.SDK_INT < 33 || context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                == PackageManager.PERMISSION_GRANTED) && notifications.areNotificationsEnabled()
                && notifications.getNotificationChannel(CHANNEL).getImportance() != NotificationManager.IMPORTANCE_NONE;
    }

    boolean canSchedule() {
        return Build.VERSION.SDK_INT < 31 || alarms.canScheduleExactAlarms();
    }

    @Override
    public boolean arm(String audio, long when) {
        if (!canSchedule() || !canNotify()) return false;
        Intent due = new Intent(context, ReminderReceiver.class).setAction(ACTION_DUE)
                .setData(new Uri.Builder().scheme("larp-sttlab").authority("reminder").appendPath(audio).build());
        PendingIntent alarm = PendingIntent.getBroadcast(context, 0, due, PendingIntent.FLAG_IMMUTABLE);
        try {
            alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, when, alarm);
            return true;
        } catch (SecurityException unavailable) {
            return false;
        }
    }

    @Override
    public boolean notify(ReminderLedger.Entry entry) {
        if (!canNotify()) return false;
        String generic = context.getString(R.string.reminder_channel);
        ReminderProposal proposal = entry.proposal;
        String title = proposal.title.isEmpty() ? generic : proposal.title;
        String text = proposal.action.isEmpty() ? proposal.quote : proposal.action;
        PendingIntent open = PendingIntent.getActivity(context, 0, new Intent(context, ReplayActivity.class),
                PendingIntent.FLAG_IMMUTABLE);
        // The lock screen sees only the generic channel title; the structured text needs an unlocked phone.
        Notification publicVersion = new Notification.Builder(context, CHANNEL)
                .setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle(generic).build();
        Notification reminder = new Notification.Builder(context, CHANNEL)
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle(title).setContentText(text)
                .setVisibility(Notification.VISIBILITY_PRIVATE).setPublicVersion(publicVersion)
                .setContentIntent(open).setAutoCancel(true).setOnlyAlertOnce(true).build();
        try {
            notifications.notify(proposal.audio, NOTIFICATION_ID, reminder);
            return true;
        } catch (SecurityException denied) {
            return false;
        }
    }

    @Override
    public boolean hasNotification(String audio) {
        for (StatusBarNotification item : notifications.getActiveNotifications()) {
            if (item.getId() == NOTIFICATION_ID && audio.equals(item.getTag())) return true;
        }
        return false;
    }
}
