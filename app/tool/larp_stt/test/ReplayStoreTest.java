package ai.larp.sttlab;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Properties;
import java.time.ZoneId;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Stream;

public final class ReplayStoreTest {
    private static final String BUILD = new String(new char[64]).replace('\0', 'a');
    private static final String EXPECTED = "Remind me to call the office at six fifteen this evening.";

    public static void main(String[] args) throws Exception {
        Path root = Paths.get(args[0]);
        Path fixtures = Paths.get(args[1]);
        ReplayStore first = new ReplayStore(root);
        String audio = save(first, fixtures.resolve("reminder.wav"));
        require(save(first, fixtures.resolve("reminder.wav")).equals(audio), "stable audio identity");
        try {
            first.save(new ByteArrayInputStream(new byte[44]));
            throw new AssertionError("invalid WAV accepted");
        } catch (ReplayStore.InvalidWave expected) {
            require(count(root.resolve("audio")) == 1, "invalid input added no file");
        }

        ReplayStore.Result pending = first.run(audio, "tara", BUILD, (wave, seconds) -> {
            require(seconds > 0 && seconds < 20, "duration");
            require(Files.isRegularFile(wave), "committed audio available to decoder");
            return ReplayStore.Decode.pending("missing");
        });
        require(pending.decode.failure.equals("missing"), "missing model pending");
        ReplayStore reopened = new ReplayStore(root);
        require(reopened.status(audio, "tara", BUILD).decode.failure.equals("missing"), "pending survives restart");

        AtomicInteger invocations = new AtomicInteger();
        ReplayStore.Decoder available = (wave, seconds) -> {
            invocations.incrementAndGet();
            return ReplayStore.Decode.completed(EXPECTED, 51);
        };
        ReplayStore.Result finished = reopened.run(audio, "tara", BUILD, available);
        require(finished.decode.text.equals(EXPECTED), "transcript finalized");
        ReplayStore.Result duplicate = new ReplayStore(root).run(audio, "tara", BUILD, available);
        require(duplicate.reused && count(root.resolve("results")) == 1, "one transcript per replay");
        require(invocations.get() == 1, "deduplicated replay skips decoder");
        require(count(root.resolve("audio")) == 1, "retry retains original audio");

        try {
            reopened.run(audio, "maya", BUILD, (wave, seconds) -> {
                throw new IllegalStateException("simulated process interruption");
            });
            throw new AssertionError("expected interruption");
        } catch (IllegalStateException expected) {
            require(reopened.status(audio, "maya", BUILD).decode.failure.equals("interrupted"), "recoverable state recorded first");
        }
        require(reopened.run(audio, "maya", BUILD, available).decode.text.equals(EXPECTED), "second model shares handoff");
        require(count(root.resolve("results")) == 2, "model builds have distinct evidence records");

        String quiet = save(reopened, fixtures.resolve("silence.wav"));
        ReplayStore.Result silent = reopened.run(quiet, "tara", BUILD, (wave, seconds) -> {
            throw new AssertionError("digital silence reached inference");
        });
        require(silent.decode.text.isEmpty() && silent.decode.failure.isEmpty(), "silence finalized empty");
        short[] samples = new short[ReplayStore.SAMPLE_RATE];
        samples[0] = 256;
        ZoneId zone = ZoneId.of("Asia/Kolkata");
        String captured = reopened.saveMicrophone(samples, samples.length, 1234, zone, true);
        Properties provenance = new Properties();
        try (InputStream file = Files.newInputStream(root.resolve("captures").resolve(captured + ".properties"))) {
            provenance.load(file);
        }
        require(provenance.getProperty("source").equals("phone_microphone"), "microphone provenance");
        require(provenance.getProperty("started_at_epoch_ms").equals("1234"), "capture start time");
        require(provenance.getProperty("capture_zone").equals(zone.getId()), "microphone capture zone");
        require(provenance.getProperty("interrupted").equals("true"), "interrupted capture metadata");
        reopened.deferCaptured(captured, "tara", BUILD);
        ReplayStore afterCapture = new ReplayStore(root);
        require(afterCapture.status(captured, "tara", BUILD).decode.failure.equals("capture_interrupted"),
                "partial microphone capture survives restart as pending");
        byte[] recorded = Files.readAllBytes(root.resolve("audio").resolve(captured + ".wav"));
        require(recorded[44] == 0 && recorded[45] == 1, "PCM samples encoded little endian");
        ReplayStore.Result playedCapture = afterCapture.run(captured, "tara", BUILD, (wave, seconds) -> {
            require(seconds == 1.0, "canonical microphone WAV duration");
            return ReplayStore.Decode.completed(EXPECTED, 60);
        });
        require(afterCapture.deferCaptured(captured, "tara", BUILD).decode.text.equals(playedCapture.decode.text),
                "capture interruption preserves existing final result");
        String imported = save(afterCapture, fixtures.resolve("reminder.wav"));
        require(afterCapture.captureClock(imported).millis == 0, "imported clip has no capture clock");
        ReplayStore.CaptureClock clock = new ReplayStore.CaptureClock(1_765_000_000_000L, zone, true);
        require(afterCapture.saveTestCapture(imported, clock), "test clock set on imported clip");
        require(!afterCapture.saveTestCapture(imported,
                new ReplayStore.CaptureClock(42, ZoneId.of("Europe/London"), true)), "first test clock wins");
        ReplayStore afterClock = new ReplayStore(root);
        ReplayStore.CaptureClock restoredClock = afterClock.captureClock(imported);
        require(restoredClock.millis == clock.millis && restoredClock.injected && restoredClock.zone.equals(zone),
                "test clock and zone survive restart independently of the current device zone");
        require(!afterClock.saveTestCapture(captured, clock), "microphone capture keeps its own record");
        require(afterClock.captureClock(captured).millis == 0, "interrupted microphone capture has no usable clock");

        samples[0]++;
        String validCapture = afterClock.saveMicrophone(samples, samples.length, 5678, zone, false);
        String duplicateMic = afterClock.saveMicrophone(samples, samples.length, 9999, ZoneId.of("Europe/London"), false);
        require(validCapture.equals(duplicateMic), "same samples keep one identity");
        ReplayStore.CaptureClock micClock = afterClock.captureClock(validCapture);
        require(micClock.millis == 5678 && micClock.zone.equals(zone) && !micClock.injected,
                "first capture clock and zone win on microphone replay");
        Path legacyCapture = root.resolve("captures").resolve(validCapture + ".properties");
        Properties legacy = new Properties();
        try (InputStream input = Files.newInputStream(legacyCapture)) {
            legacy.load(input);
        }
        legacy.remove("capture_zone");
        ReplayStore.writeProperties(legacyCapture, legacy);
        require(afterClock.captureClock(validCapture).millis == 0, "legacy captures without a zone cannot schedule");
        try {
            afterClock.saveTestCapture("0".repeat(64), clock);
            throw new AssertionError("test clock on unknown clip");
        } catch (java.io.IOException expected) {
            // A test clock needs a saved clip.
        }
        System.out.println("ReplayStore passed: missing assets, retry, replay, interruption, silence, microphone WAV,"
                + " and test capture clock");

    }

    private static String save(ReplayStore store, Path path) throws Exception {
        try (InputStream input = Files.newInputStream(path)) {
            return store.save(input);
        }
    }

    private static long count(Path path) throws Exception {
        try (Stream<Path> items = Files.list(path)) {
            return items.count();
        }
    }

    private static void require(boolean condition, String behavior) {
        if (!condition) throw new AssertionError(behavior);
    }
}
