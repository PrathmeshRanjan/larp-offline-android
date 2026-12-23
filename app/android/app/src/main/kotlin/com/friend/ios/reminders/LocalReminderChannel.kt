package com.friend.ios.reminders

import android.Manifest
import android.app.Activity
import android.app.AlarmManager
import android.app.NotificationManager
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.time.ZoneId

object LocalReminderChannel {
    fun register(activity: Activity, messenger: BinaryMessenger) {
        val available = available(activity)
        MethodChannel(messenger, "ai.larp/reminders").setMethodCallHandler { call, result ->
            if (call.method == "isAvailable") {
                result.success(available)
                return@setMethodCallHandler
            }
            if (!available) {
                result.notImplemented()
                return@setMethodCallHandler
            }
            when (call.method) {
                "timeZone" -> result.success(ZoneId.systemDefault().id)
                "reconcile" -> LocalReminderReceiver.requestReconcile(activity) { ok ->
                    activity.runOnUiThread {
                        if (ok) result.success(null) else result.error("reminder_store", "Reconciliation failed", null)
                    }
                }
                "openPermissions" -> {
                    try {
                        openPermissions(activity)
                        result.success(null)
                    } catch (unavailable: android.content.ActivityNotFoundException) {
                        result.error("reminder_settings", "Settings unavailable", null)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    fun onResume(activity: Activity) {
        if (available(activity)) LocalReminderReceiver.requestReconcile(activity) { }
    }

    @Suppress("DEPRECATION")
    private fun available(activity: Activity): Boolean {
        val receiver = ComponentName(activity, LocalReminderReceiver::class.java)
        return runCatching { activity.packageManager.getReceiverInfo(receiver, 0).enabled }.getOrDefault(false)
    }

    private fun openPermissions(activity: Activity) {
        if (Build.VERSION.SDK_INT >= 33 &&
            activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED &&
            activity.shouldShowRequestPermissionRationale(Manifest.permission.POST_NOTIFICATIONS)
        ) {
            activity.requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 504)
            return
        }
        val notifications = activity.getSystemService(NotificationManager::class.java)
        val channel = notifications.getNotificationChannel(AndroidReminderEffects.CHANNEL)
        val appSettings = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
            .putExtra(Settings.EXTRA_APP_PACKAGE, activity.packageName)
        val alarms = activity.getSystemService(AlarmManager::class.java)
        val intent = when {
            !notifications.areNotificationsEnabled() -> appSettings
            channel?.importance == NotificationManager.IMPORTANCE_NONE ->
                Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS)
                    .putExtra(Settings.EXTRA_APP_PACKAGE, activity.packageName)
                    .putExtra(Settings.EXTRA_CHANNEL_ID, AndroidReminderEffects.CHANNEL)
            Build.VERSION.SDK_INT >= 31 && !alarms.canScheduleExactAlarms() ->
                Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, Uri.parse("package:${activity.packageName}"))
            else -> appSettings
        }
        activity.startActivity(intent)
    }
}
