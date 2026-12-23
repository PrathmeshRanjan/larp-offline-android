package ai.larp.sttlab;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Properties;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/** One immutable approval and one Android effect identity per audio digest. */
final class ReminderLedger {
    enum State { APPROVED, SCHEDULED, DECLINED, NOTIFIED, MISSED }

    interface Effects {
        boolean arm(String audio, long when);
        boolean notify(Entry entry);
        boolean hasNotification(String audio);
    }

    static final class Entry {
        final ReminderProposal proposal;
        final long due;
        final String approvedZone;
        final State state;

        Entry(ReminderProposal proposal, long due, String approvedZone, State state) {
            this.proposal = proposal;
            this.due = due;
            this.approvedZone = approvedZone;
            this.state = state;
        }
    }

    // The activity and alarm receiver may construct separate ledger instances.
    private static final Object MUTEX = new Object();
    private final Path directory;
    private final Effects effects;

    ReminderLedger(Path directory, Effects effects) throws IOException {
        this.directory = Files.createDirectories(directory);
        this.effects = effects;
    }

    Entry decision(String audio) throws IOException {
        synchronized (MUTEX) {
            return read(audio);
        }
    }

    Entry approve(ReminderProposal proposal, long due, String zone, long now) throws IOException {
        synchronized (MUTEX) {
            Entry existing = read(proposal.audio);
            if (existing != null) return existing;
            if (due <= now) throw new IllegalArgumentException("Reminder time is in the past");
            Entry approved = save(new Entry(proposal, due, zone, State.APPROVED));
            return arm(approved);
        }
    }

    Entry decline(ReminderProposal proposal) throws IOException {
        synchronized (MUTEX) {
            Entry existing = read(proposal.audio);
            return existing == null ? save(new Entry(proposal, 0, "", State.DECLINED)) : existing;
        }
    }

    void reconcile(long now) throws IOException {
        reconcile(now, false);
    }

    void restoreAfterBoot(long now) throws IOException {
        // AlarmManager cleared the old schedules. BOOT_COMPLETED runs after first unlock.
        reconcile(now, true);
    }

    private void reconcile(long now, boolean rebooted) throws IOException {
        synchronized (MUTEX) {
            IOException error = null;
            try (Stream<Path> files = Files.list(directory)) {
                for (Path entry : files.collect(Collectors.toList())) {
                    String name = entry.getFileName().toString();
                    if (!name.matches("[a-f0-9]{64}\\.properties")) continue;
                    try {
                        reconcileEntry(read(name.substring(0, 64)), now, rebooted);
                    } catch (IOException unreadable) {
                        if (error == null) error = new IOException("Reminder reconciliation incomplete");
                        error.addSuppressed(unreadable);
                    }
                }
            }
            if (error != null) throw error;
        }
    }

    private void reconcileEntry(Entry item, long now, boolean rebooted) throws IOException {
        if (item == null || (item.state != State.APPROVED && item.state != State.SCHEDULED)) return;
        if (effects.hasNotification(item.proposal.audio)) {
            save(withState(item, State.NOTIFIED));
        } else if (item.due > now) {
            arm(item);
        } else if (rebooted || item.state == State.APPROVED || now - item.due >= 60_000) {
            save(withState(item, State.MISSED));
        }
    }

    void fire(String audio, long now) throws IOException {
        synchronized (MUTEX) {
            Entry entry = read(audio);
            if (entry == null || (entry.state != State.APPROVED && entry.state != State.SCHEDULED)) return;
            if (entry.due > now) {
                arm(entry);
                return;
            }
            boolean posted = effects.hasNotification(audio) || effects.notify(entry);
            save(withState(entry, posted ? State.NOTIFIED : State.MISSED));
        }
    }

    private Entry arm(Entry entry) throws IOException {
        State state = effects.arm(entry.proposal.audio, entry.due) ? State.SCHEDULED : State.APPROVED;
        return entry.state == state ? entry : save(withState(entry, state));
    }

    private static Entry withState(Entry entry, State state) {
        return new Entry(entry.proposal, entry.due, entry.approvedZone, state);
    }

    private Entry read(String audio) throws IOException {
        Path path = file(audio);
        if (!Files.exists(path)) return null;
        Properties p = new Properties();
        try {
            try (InputStream stream = Files.newInputStream(path)) {
                p.load(stream);
            }
            if (!audio.equals(p.getProperty("audio_sha256"))) throw new IllegalArgumentException("Audio key mismatch");
            // Rows written before structuring carry only the transcript build and quote.
            ReminderProposal evidence = new ReminderProposal(audio, p.getProperty("model_build", ""),
                    p.getProperty("structurer_build", ""), p.getProperty("title", ""), p.getProperty("action", ""),
                    p.getProperty("quote", ""), p.getProperty("owner", "self"), p.getProperty("when_type", ""),
                    Long.parseLong(p.getProperty("captured_at_epoch_ms")), Long.parseLong(p.getProperty("suggested_at_epoch_ms")));
            return new Entry(evidence, Long.parseLong(p.getProperty("due_epoch_ms")), p.getProperty("approved_zone"),
                    State.valueOf(p.getProperty("state")));
        } catch (RuntimeException invalid) {
            throw new IOException("Invalid reminder record", invalid);
        }
    }

    private Entry save(Entry entry) throws IOException {
        ReminderProposal evidence = entry.proposal;
        Properties p = new Properties();
        p.setProperty("audio_sha256", evidence.audio);
        p.setProperty("model_build", evidence.sttBuild);
        p.setProperty("structurer_build", evidence.structurerBuild);
        p.setProperty("title", evidence.title);
        p.setProperty("action", evidence.action);
        p.setProperty("quote", evidence.quote);
        p.setProperty("owner", evidence.owner);
        p.setProperty("when_type", evidence.whenType);
        p.setProperty("captured_at_epoch_ms", Long.toString(evidence.capturedAt));
        p.setProperty("suggested_at_epoch_ms", Long.toString(evidence.suggestedAt));
        p.setProperty("due_epoch_ms", Long.toString(entry.due));
        p.setProperty("approved_zone", entry.approvedZone);
        p.setProperty("state", entry.state.name());
        ReplayStore.writeProperties(file(evidence.audio), p);
        return entry;
    }

    private Path file(String audio) {
        if (!audio.matches("[a-f0-9]{64}")) throw new IllegalArgumentException("Invalid audio key");
        return directory.resolve(audio + ".properties");
    }
}
