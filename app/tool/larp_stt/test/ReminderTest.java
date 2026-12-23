package ai.larp.sttlab;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Duration;
import java.time.ZonedDateTime;
import java.util.HashMap;
import java.util.Map;

public final class ReminderTest {
    private static final String AUDIO = new String(new char[64]).replace('\0', 'a');
    private static final String DECLINED_AUDIO = AUDIO.replace('a', 'b');
    private static final String BLOCKED_AUDIO = AUDIO.replace('a', 'c');
    private static final String LEGACY_AUDIO = AUDIO.replace('a', '9');
    private static final String STT = "tested-transcript-build";
    private static final String QWEN = "tested-structurer-build";
    private static final String QUOTE = "Do ghante baad dawai leni hai.";
    private static final long CAPTURED = time("14:10");
    private static final long SUGGESTED = time("16:10");
    private static final long REVIEWED = time("16:30");

    private static final class FakeEffects implements ReminderLedger.Effects {
        final Map<String, Long> alarms = new HashMap<>();
        final Map<String, Integer> notices = new HashMap<>();
        final Map<String, String> titles = new HashMap<>();
        boolean allowed = true;

        @Override public boolean arm(String audio, long when) {
            if (!allowed) return false;
            alarms.put(audio, when);
            return true;
        }

        @Override public boolean notify(ReminderLedger.Entry entry) {
            if (!allowed) return false;
            notices.merge(entry.proposal.audio, 1, Integer::sum);
            titles.put(entry.proposal.audio, entry.proposal.title + " / " + entry.proposal.action);
            return true;
        }

        @Override public boolean hasNotification(String audio) {
            return notices.containsKey(audio);
        }
    }

    public static void main(String[] args) throws Exception {
        Path state = Paths.get(args[0]);
        FakeEffects effects = new FakeEffects();
        ReminderLedger ledger = new ReminderLedger(state, effects);
        ReminderProposal proposal = propose(AUDIO, QUOTE);
        require(effects.alarms.isEmpty() && ledger.decision(AUDIO) == null, "proposal has no effects");
        try {
            ledger.approve(proposal, CAPTURED, "Asia/Kolkata", time("14:15"));
            throw new AssertionError("expired approval accepted");
        } catch (IllegalArgumentException expired) {
            require(ledger.decision(AUDIO) == null, "expired time writes no decision");
        }
        ReminderLedger.Entry approved = ledger.approve(proposal, REVIEWED, "Asia/Kolkata", time("14:15"));
        require(approved.state == ReminderLedger.State.SCHEDULED && approved.due == REVIEWED,
                "approved edited time schedules");
        require(approved.proposal.suggestedAt == SUGGESTED, "approval retains original proposal time");

        ReminderLedger reopened = new ReminderLedger(state, effects);
        ReminderProposal stored = reopened.decision(AUDIO).proposal;
        require(stored.title.equals("Dawai lo") && stored.action.equals("Dawai leni hai") && stored.owner.equals("self")
                && stored.whenType.equals("relative") && stored.sttBuild.equals(STT) && stored.structurerBuild.equals(QWEN)
                && stored.quote.equals(QUOTE) && stored.capturedAt == CAPTURED, "structured fields survive restart");
        require(reopened.approve(proposal, SUGGESTED, "UTC", time("14:16")).due == REVIEWED,
                "repeat approval preserves exact payload");
        effects.alarms.clear();
        reopened.reconcile(time("14:17"));
        require(effects.alarms.size() == 1 && effects.alarms.get(AUDIO) == REVIEWED, "relaunch rearms one reminder");
        reopened.fire(AUDIO, time("16:29"));
        require(effects.notices.isEmpty(), "early dispatch cannot notify");
        reopened.fire(AUDIO, REVIEWED);
        reopened.fire(AUDIO, REVIEWED + Duration.ofSeconds(20).toMillis());
        require(effects.notices.get(AUDIO) == 1, "duplicate dispatch posts one notification");
        require(effects.titles.get(AUDIO).equals("Dawai lo / Dawai leni hai"), "notification carries the structured title and action");
        require(reopened.decision(AUDIO).state == ReminderLedger.State.NOTIFIED, "notification outcome persisted");

        ReminderProposal rejected = propose(DECLINED_AUDIO, QUOTE);
        reopened.decline(rejected);
        reopened.approve(rejected, REVIEWED, "Asia/Kolkata", time("14:18"));
        require(reopened.decision(DECLINED_AUDIO).state == ReminderLedger.State.DECLINED
                && !effects.alarms.containsKey(DECLINED_AUDIO), "decline stays suggestion only");
        effects.allowed = false;
        ReminderProposal blocked = propose(BLOCKED_AUDIO, QUOTE);
        require(reopened.approve(blocked, REVIEWED, "Asia/Kolkata", time("14:18")).state == ReminderLedger.State.APPROVED,
                "blocked schedule retains approval");
        reopened.reconcile(REVIEWED + 1000);
        require(reopened.decision(BLOCKED_AUDIO).state == ReminderLedger.State.MISSED,
                "expired blocked reminder becomes missed");

        Files.write(state.resolve(LEGACY_AUDIO + ".properties"), String.join("\n",
                "audio_sha256=" + LEGACY_AUDIO, "model_build=old-build", "quote=" + QUOTE,
                "captured_at_epoch_ms=" + CAPTURED, "suggested_at_epoch_ms=" + SUGGESTED,
                "due_epoch_ms=" + REVIEWED, "approved_zone=Asia/Kolkata", "state=SCHEDULED").getBytes(StandardCharsets.UTF_8));
        ReminderProposal legacy = reopened.decision(LEGACY_AUDIO).proposal;
        require(legacy.sttBuild.equals("old-build") && legacy.title.isEmpty() && legacy.action.isEmpty()
                && legacy.structurerBuild.isEmpty() && legacy.quote.equals(QUOTE), "records written before structuring still load");

        verifyBootRecovery(state.resolve("boot"));
        System.out.println("Reminder tests passed: edited approval, restart, structured notification, decline, missed state, legacy rows, and reboot recovery");
    }

    private static void verifyBootRecovery(Path state) throws Exception {
        String future = AUDIO.replace('a', 'd');
        String expired = AUDIO.replace('a', 'e');
        String blocked = AUDIO.replace('a', 'f');
        String corrupt = AUDIO.replace('a', '0');
        FakeEffects oldOs = new FakeEffects();
        ReminderLedger beforeBoot = new ReminderLedger(state, oldOs);
        beforeBoot.approve(propose(future, QUOTE), REVIEWED, "Asia/Kolkata", CAPTURED);
        beforeBoot.approve(propose(expired, QUOTE), SUGGESTED, "Asia/Kolkata", CAPTURED);
        beforeBoot.decline(propose(DECLINED_AUDIO, QUOTE));
        beforeBoot.approve(propose(AUDIO, QUOTE), SUGGESTED, "Asia/Kolkata", CAPTURED);
        beforeBoot.fire(AUDIO, SUGGESTED);
        oldOs.allowed = false;
        beforeBoot.approve(propose(blocked, QUOTE), REVIEWED, "Asia/Kolkata", CAPTURED);
        Files.write(state.resolve(corrupt + ".properties"), "invalid=\\uXYZ0".getBytes(StandardCharsets.UTF_8));

        FakeEffects restartedOs = new FakeEffects();
        ReminderLedger afterBoot = new ReminderLedger(state, restartedOs);
        long unlocked = SUGGESTED + 2_000;
        try {
            afterBoot.restoreAfterBoot(unlocked);
            throw new AssertionError("corrupt row was not reported");
        } catch (java.io.IOException expected) {
            require(expected.getSuppressed().length == 1, "one corrupt row reported");
        }
        require(restartedOs.alarms.size() == 2, "future approvals recovered despite corrupt row");
        require(restartedOs.alarms.get(future) == REVIEWED && restartedOs.alarms.get(blocked) == REVIEWED,
                "exact approved times survive reboot");
        require(afterBoot.decision(expired).state == ReminderLedger.State.MISSED,
                "a reminder that elapsed during reboot is immediately missed");
        require(afterBoot.decision(DECLINED_AUDIO).state == ReminderLedger.State.DECLINED,
                "declines survive reboot");
        require(afterBoot.decision(AUDIO).state == ReminderLedger.State.NOTIFIED,
                "already posted notification stays final without rearming");
        require(restartedOs.notices.isEmpty(), "unlocked boot does not post stale notifications");

        Files.delete(state.resolve(corrupt + ".properties"));
        afterBoot.restoreAfterBoot(unlocked);
        require(restartedOs.alarms.size() == 2, "repeated boot signal replaces the same alarm keys");
        restartedOs.allowed = false;
        restartedOs.alarms.clear();
        afterBoot.restoreAfterBoot(unlocked);
        require(afterBoot.decision(future).state == ReminderLedger.State.APPROVED && restartedOs.alarms.isEmpty(),
                "permission loss leaves approved reminders pending after boot");
    }

    private static ReminderProposal propose(String audio, String quote) {
        return new ReminderProposal(audio, STT, QWEN, "Dawai lo", "Dawai leni hai", quote, "self", "relative",
                CAPTURED, SUGGESTED);
    }

    private static long time(String local) {
        return ZonedDateTime.parse("2026-11-29T" + local + ":00+05:30[Asia/Kolkata]").toInstant().toEpochMilli();
    }

    private static void require(boolean check, String message) {
        if (!check) throw new AssertionError(message);
    }
}
