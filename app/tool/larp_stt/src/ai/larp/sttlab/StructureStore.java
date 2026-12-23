package ai.larp.sttlab;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.ZoneId;
import java.util.Properties;

/**
 * One structured-reminder record per audio digest, transcript build and structurer build.
 * A pending record is retried; a final record (proposal or abstention) is reused without running the model.
 */
final class StructureStore {
    interface Runner {
        Output run(String prompt) throws IOException;
    }

    static final class Output {
        final String failure;
        final String stdout;
        final long millis;

        private Output(String failure, String stdout, long millis) {
            this.failure = failure;
            this.stdout = stdout;
            this.millis = millis;
        }

        static Output completed(String stdout, long millis) {
            return new Output("", stdout, millis);
        }

        static Output pending(String failure) {
            return new Output(failure, "", -1);
        }
    }

    static final class Record {
        final String audio;
        final String sttBuild;
        final String structurerBuild;
        final String state;
        final String reason;
        final ReminderStructurer.Fields fields;
        final long capturedAt;
        final long suggestedAt;
        final String zone;
        final long elapsedMillis;
        final boolean reused;

        Record(String audio, String sttBuild, String structurerBuild, String state, String reason,
                ReminderStructurer.Fields fields, long capturedAt, long suggestedAt, String zone, long elapsedMillis,
                boolean reused) {
            this.audio = audio;
            this.sttBuild = sttBuild;
            this.structurerBuild = structurerBuild;
            this.state = state;
            this.reason = reason;
            this.fields = fields;
            this.capturedAt = capturedAt;
            this.suggestedAt = suggestedAt;
            this.zone = zone;
            this.elapsedMillis = elapsedMillis;
            this.reused = reused;
        }

        boolean pending() {
            return state.equals("pending");
        }

        /** The reviewable proposal, or null when the record is pending or an abstention. */
        ReminderProposal proposal() {
            if (pending() || !reason.isEmpty() || fields == null) return null;
            return new ReminderProposal(audio, sttBuild, structurerBuild, fields.title, fields.action, fields.quote,
                    fields.owner, fields.whenType, capturedAt, suggestedAt);
        }
    }

    private final Path records;

    StructureStore(Path root) throws IOException {
        records = Files.createDirectories(root.resolve("structures"));
    }

    synchronized Record run(String audio, String sttBuild, String transcript, long capturedAt, ZoneId zone,
            String structurerBuild, Runner runner) throws IOException {
        Path file = recordPath(audio, sttBuild, structurerBuild);
        if (Files.exists(file)) {
            Record existing = read(file, audio, sttBuild, structurerBuild, true);
            if (!existing.pending() && existing.capturedAt == capturedAt && existing.zone.equals(zone.getId())) {
                return existing;
            }
        }
        write(file, new Record(audio, sttBuild, structurerBuild, "pending", "interrupted", null, capturedAt, 0,
                zone.getId(), -1, false));
        Output output = runner.run(ReminderStructurer.prompt(transcript, capturedAt, zone));
        Record record;
        if (!output.failure.isEmpty()) {
            record = new Record(audio, sttBuild, structurerBuild, "pending", output.failure, null, capturedAt, 0,
                    zone.getId(), -1, false);
        } else {
            ReminderStructurer.Outcome outcome = ReminderStructurer.parse(output.stdout, transcript, audio, sttBuild,
                    structurerBuild, capturedAt, zone);
            boolean pending = outcome.state == ReminderStructurer.State.PENDING;
            long suggestedAt = outcome.proposal == null ? 0 : outcome.proposal.suggestedAt;
            record = new Record(audio, sttBuild, structurerBuild, pending ? "pending" : "final", outcome.reason,
                    outcome.fields, capturedAt, suggestedAt, zone.getId(), output.millis, false);
        }
        write(file, record);
        return record;
    }

    synchronized Record status(String audio, String sttBuild, String structurerBuild) throws IOException {
        Path file = recordPath(audio, sttBuild, structurerBuild);
        return Files.exists(file) ? read(file, audio, sttBuild, structurerBuild, false) : null;
    }

    synchronized Record status(String audio, String sttBuild, String structurerBuild, ReplayStore.CaptureClock clock)
            throws IOException {
        Record record = status(audio, sttBuild, structurerBuild);
        return record != null && record.capturedAt == clock.millis && record.zone.equals(clock.zone.getId())
                ? record : null;
    }

    private Path recordPath(String audio, String sttBuild, String structurerBuild) {
        if (!audio.matches("[a-f0-9]{64}") || !sttBuild.matches("[a-f0-9]{64}") || !structurerBuild.matches("[a-f0-9]{64}")) {
            throw new IllegalArgumentException("Invalid structure identity");
        }
        return records.resolve(audio + "-" + sttBuild.substring(0, 16) + "-" + structurerBuild.substring(0, 16)
                + "-v" + ReminderStructurer.VERSION + ".properties");
    }

    private static void write(Path file, Record record) throws IOException {
        Properties p = new Properties();
        p.setProperty("audio_sha256", record.audio);
        p.setProperty("stt_build", record.sttBuild);
        p.setProperty("structurer_build", record.structurerBuild);
        p.setProperty("structurer_version", Integer.toString(ReminderStructurer.VERSION));
        p.setProperty("state", record.state);
        p.setProperty("reason", record.reason);
        p.setProperty("captured_at_epoch_ms", Long.toString(record.capturedAt));
        p.setProperty("suggested_at_epoch_ms", Long.toString(record.suggestedAt));
        p.setProperty("zone", record.zone);
        p.setProperty("elapsed_ms", Long.toString(record.elapsedMillis));
        ReminderStructurer.Fields f = record.fields;
        if (f != null) {
            p.setProperty("kind", f.kind);
            p.setProperty("owner", f.owner);
            p.setProperty("title", f.title);
            p.setProperty("action", f.action);
            p.setProperty("when_type", f.whenType);
            p.setProperty("when_minutes", Integer.toString(f.minutes));
            p.setProperty("when_hour", Integer.toString(f.hour));
            p.setProperty("when_minute", Integer.toString(f.minute));
            p.setProperty("when_day_offset", Integer.toString(f.dayOffset));
            p.setProperty("quote", f.quote);
            p.setProperty("confidence", f.confidence);
            p.setProperty("model_reason", f.reason);
        }
        ReplayStore.writeProperties(file, p);
    }

    private static Record read(Path file, String audio, String sttBuild, String structurerBuild, boolean reused)
            throws IOException {
        Properties p = new Properties();
        try (InputStream input = Files.newInputStream(file)) {
            p.load(input);
        }
        if (!audio.equals(p.getProperty("audio_sha256")) || !sttBuild.equals(p.getProperty("stt_build"))
                || !structurerBuild.equals(p.getProperty("structurer_build"))) {
            throw new IOException("Structure record identity mismatch");
        }
        try {
            ReminderStructurer.Fields fields = null;
            if (p.containsKey("kind")) {
                fields = new ReminderStructurer.Fields(p.getProperty("kind"), p.getProperty("owner"), p.getProperty("title"),
                        p.getProperty("action"), p.getProperty("when_type"), Integer.parseInt(p.getProperty("when_minutes")),
                        Integer.parseInt(p.getProperty("when_hour")), Integer.parseInt(p.getProperty("when_minute")),
                        Integer.parseInt(p.getProperty("when_day_offset")), p.getProperty("quote"), p.getProperty("confidence"),
                        p.getProperty("model_reason"));
            }
            String state = "final".equals(p.getProperty("state")) ? "final" : "pending";
            return new Record(audio, sttBuild, structurerBuild, state, p.getProperty("reason", "interrupted"), fields,
                    Long.parseLong(p.getProperty("captured_at_epoch_ms")), Long.parseLong(p.getProperty("suggested_at_epoch_ms")),
                    p.getProperty("zone", ""), Long.parseLong(p.getProperty("elapsed_ms")), reused);
        } catch (RuntimeException invalid) {
            throw new IOException("Invalid structure record", invalid);
        }
    }
}
