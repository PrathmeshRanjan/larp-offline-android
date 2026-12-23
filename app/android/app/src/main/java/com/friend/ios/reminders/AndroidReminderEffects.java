package com.friend.ios.reminders;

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

import java.util.function.Predicate;

/** Android 10+ effect adapter for the stable reminder ID. Content is provided by the approved store row. */
final class AndroidReminderEffects implements ReminderReconciler.Effects {
    static final String ACTION_DUE = "ai.larp.reminders.DUE";
    static final String CHANNEL = "larp_approved_reminders";
    private static final int NOTIFICATION_ID = 1;

    interface ContentReader {
        /** A missing or unreadable draft payload may use the generic notification. */
        Content read(String effectId);
    }

    static final class Content {
        final String title;
        final String action;

        Content(String title, String action) {
            this.title = title;
            this.action = action;
        }
    }

    private final Context context;
    private final Class<? extends android.content.BroadcastReceiver> receiver;
    private final String genericTitle;
    private final ContentReader content;
    private final AlarmManager alarms;
    private final NotificationManager notifications;

    AndroidReminderEffects(Context context, Class<? extends android.content.BroadcastReceiver> receiver,
                           String genericTitle, ContentReader content) {
        this.context = context.getApplicationContext();
        this.receiver = receiver;
        this.genericTitle = genericTitle;
        this.content = content;
        alarms = this.context.getSystemService(AlarmManager.class);
        notifications = this.context.getSystemService(NotificationManager.class);
        notifications.createNotificationChannel(new NotificationChannel(
                CHANNEL, genericTitle, NotificationManager.IMPORTANCE_DEFAULT));
    }

    @Override
    public boolean arm(String effectId, long dueAtMillis) {
        if (!canNotify() || (Build.VERSION.SDK_INT >= 31 && !alarms.canScheduleExactAlarms())) return false;
        try {
            alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, dueAtMillis,
                    alarm(effectId, PendingIntent.FLAG_IMMUTABLE));
            return true;
        } catch (SecurityException revoked) {
            return false;
        }
    }

    void cancel(String effectId) {
        PendingIntent alarm = alarm(effectId, PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_NO_CREATE);
        if (alarm != null) {
            alarms.cancel(alarm);
            alarm.cancel();
        }
        notifications.cancel(effectId, NOTIFICATION_ID);
    }

    @Override
    public boolean notify(String effectId) {
        if (!canNotify()) return false;
        Content secured = content.read(effectId);
        Notification publicVersion = new Notification.Builder(context, CHANNEL)
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle(genericTitle)
                .build();
        Notification.Builder builder = new Notification.Builder(context, CHANNEL)
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle(secured == null ? genericTitle : secured.title)
                .setVisibility(Notification.VISIBILITY_PRIVATE)
                .setPublicVersion(publicVersion)
                .setOnlyAlertOnce(true)
                .setAutoCancel(true);
        if (secured != null) builder.setContentText(secured.action);
        Intent launcher = context.getPackageManager().getLaunchIntentForPackage(context.getPackageName());
        if (launcher != null) {
            builder.setContentIntent(PendingIntent.getActivity(context, 0, launcher, PendingIntent.FLAG_IMMUTABLE));
        }
        try {
            notifications.notify(effectId, NOTIFICATION_ID, builder.build());
            return true;
        } catch (SecurityException revoked) {
            return false;
        }
    }

    void cancelOrphanedNotifications(Predicate<String> hasEffect) {
        for (StatusBarNotification item : notifications.getActiveNotifications()) {
            if (item.getId() == NOTIFICATION_ID && CHANNEL.equals(item.getNotification().getChannelId())
                    && item.getTag() != null && !hasEffect.test(item.getTag())) {
                cancel(item.getTag());
            }
        }
    }

    @Override
    public boolean hasNotification(String effectId) {
        for (StatusBarNotification active : notifications.getActiveNotifications()) {
            if (active.getId() == NOTIFICATION_ID && effectId.equals(active.getTag())) return true;
        }
        return false;
    }

    private boolean canNotify() {
        return (Build.VERSION.SDK_INT < 33
                || context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED)
                && notifications.areNotificationsEnabled()
                && notifications.getNotificationChannel(CHANNEL).getImportance() != NotificationManager.IMPORTANCE_NONE;
    }

    private PendingIntent alarm(String effectId, int flags) {
        Uri identity = new Uri.Builder().scheme("larp-reminders").authority(context.getPackageName())
                .appendPath(effectId).build();
        Intent intent = new Intent(context, receiver).setAction(ACTION_DUE).setData(identity);
        return PendingIntent.getBroadcast(context, 0, intent, flags);
    }
}
