package com.friend.ios.reminders;

/** Recovery logic for the Flutter store's approved reminder row. */
final class ReminderReconciler {
    enum State { APPROVED, SCHEDULED, NOTIFIED, MISSED, FAILED }
    enum Trigger { APP, BOOT, ALARM }

    private static final long DELIVERY_GRACE_MILLIS = 60_000L;

    interface Effects {
        boolean hasNotification(String effectId);
        boolean arm(String effectId, long dueAtMillis);
        boolean notify(String effectId);
    }

    private ReminderReconciler() {}

    /**
     * The caller holds the effect store's write transaction while applying this transition, and
     * persists the returned state. Only an alarm callback can post. Reopening or rebooting can
     * re-arm a future alarm, or mark an expired one missed.
     */
    static State reconcile(String effectId, long dueAtMillis, State state, long nowMillis,
                           Trigger trigger, Effects effects) {
        if (effectId == null || !effectId.matches("[a-f0-9]{64}") || dueAtMillis <= 0) {
            throw new IllegalArgumentException("Invalid approved reminder");
        }
        if (state == State.NOTIFIED || state == State.MISSED || state == State.FAILED) return state;
        if (effects.hasNotification(effectId)) return State.NOTIFIED;
        if (nowMillis < dueAtMillis) {
            return effects.arm(effectId, dueAtMillis) ? State.SCHEDULED : State.APPROVED;
        }
        if (trigger == Trigger.ALARM && state == State.SCHEDULED && effects.notify(effectId)) return State.NOTIFIED;
        if (trigger == Trigger.APP && state == State.SCHEDULED && nowMillis - dueAtMillis < DELIVERY_GRACE_MILLIS) {
            // Opening the app at the due time can race the alarm callback already queued by Android.
            return State.SCHEDULED;
        }
        return State.MISSED;
    }
}
