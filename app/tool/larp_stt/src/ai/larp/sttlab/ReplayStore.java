package ai.larp.sttlab;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.DateTimeException;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.util.Locale;
import java.util.Properties;

/** Stores the lab's immutable WAV and one result per audio digest and model build. */
final class ReplayStore {
    static final int SAMPLE_RATE = 16_000;
    static final int MAX_FRAMES = 20 * SAMPLE_RATE;
    private static final int MAX_WAV_BYTES = MAX_FRAMES * 2 + 44;
    /** Capture source for a debug test clock; see the reminder contract's {@code injected_test}. */
    static final String TEST_CLOCK = "injected_test";

    static final class CaptureClock {
        static final CaptureClock UNKNOWN = new CaptureClock(0, ZoneOffset.UTC, false);

        final long millis;
        final ZoneId zone;
        final boolean injected;

        CaptureClock(long millis, ZoneId zone, boolean injected) {
            this.millis = millis;
            this.zone = zone;
            this.injected = injected;
        }
    }

    interface Decoder {
        Decode decode(Path wave, double seconds);
    }

    static final class Decode {
        final String failure;
        final String text;
        final long millis;
        final long loadMillis;
        final long decodeMillis;

        private Decode(String failure, String text, long millis, long loadMillis, long decodeMillis) {
            this.failure = failure;
            this.text = text;
            this.millis = millis;
            this.loadMillis = loadMillis;
            this.decodeMillis = decodeMillis;
        }

        static Decode completed(String text, long millis) {
            return completed(text, millis, -1, -1);
        }

        static Decode completed(String text, long millis, long loadMillis, long decodeMillis) {
            return new Decode("", text, millis, loadMillis, decodeMillis);
        }

        static Decode pending(String failure) {
            return new Decode(failure, "", -1, -1, -1);
        }
    }

    static final class Result {
        final String audio;
        final String model;
        final String build;
        final Decode decode;
        final boolean reused;

        Result(String audio, String model, String build, Decode decode, boolean reused) {
            this.audio = audio;
            this.model = model;
            this.build = build;
            this.decode = decode;
            this.reused = reused;
        }
    }

    static final class InvalidWave extends IOException {
        InvalidWave() {
            super("Expected a canonical mono PCM16 WAV at 16 kHz, up to 20 seconds");
        }
    }

    private final Path inputs;
    private final Path results;
    private final Path captures;

    ReplayStore(Path root) throws IOException {
        inputs = Files.createDirectories(root.resolve("audio"));
        results = Files.createDirectories(root.resolve("results"));
        captures = Files.createDirectories(root.resolve("captures"));
    }

    synchronized String save(InputStream input) throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[16_384];
        int count;
        while ((count = input.read(buffer)) != -1) {
            if (bytes.size() + count > MAX_WAV_BYTES) throw new InvalidWave();
            bytes.write(buffer, 0, count);
        }
        return saveWave(bytes.toByteArray());
    }

    synchronized String saveMicrophone(short[] samples, int count, long startedAtMillis, ZoneId zone,
            boolean interrupted) throws IOException {
        if (count <= 0 || count > MAX_FRAMES || count > samples.length) throw new InvalidWave();
        ByteBuffer wav = ByteBuffer.allocate(44 + count * 2).order(ByteOrder.LITTLE_ENDIAN);
        wav.putInt(0x46464952).putInt(36 + count * 2).putInt(0x45564157);
        wav.putInt(0x20746d66).putInt(16).putShort((short) 1).putShort((short) 1);
        wav.putInt(SAMPLE_RATE).putInt(SAMPLE_RATE * 2).putShort((short) 2).putShort((short) 16);
        wav.putInt(0x61746164).putInt(count * 2);
        for (int i = 0; i < count; i++) wav.putShort(samples[i]);
        String hash = saveWave(wav.array());
        Path file = captures.resolve(hash + ".properties");
        if (Files.exists(file)) return hash;
        Properties capture = new Properties();
        capture.setProperty("source", "phone_microphone");
        capture.setProperty("audio_sha256", hash);
        capture.setProperty("started_at_epoch_ms", Long.toString(startedAtMillis));
        capture.setProperty("sample_count", Integer.toString(count));
        capture.setProperty("sample_rate", Integer.toString(SAMPLE_RATE));
        capture.setProperty("interrupted", Boolean.toString(interrupted));
        capture.setProperty("capture_zone", zone.getId());
        writeProperties(file, capture);
        return hash;
    }

    /**
     * Gives an imported or fixture clip a test capture clock (the contract's {@code injected_test}), so it can
     * be scheduled like a recording started at {@code startedAtMillis}. The first capture record for a clip
     * wins: a microphone record or an earlier test clock is never replaced, which keeps the cached proposal
     * and the clip's reminder identity consistent. Returns whether this call set the clock.
     */
    synchronized boolean saveTestCapture(String audio, CaptureClock clock) throws IOException {
        if (!audio.matches("[a-f0-9]{64}")) throw new IllegalArgumentException("Invalid audio identity");
        if (clock.millis <= 0 || !clock.injected) throw new IllegalArgumentException("Invalid test capture time");
        if (!Files.isRegularFile(inputs.resolve(audio + ".wav"))) throw new IOException("Unknown clip");
        Path file = captures.resolve(audio + ".properties");
        if (Files.exists(file)) return false;
        Properties capture = new Properties();
        capture.setProperty("source", TEST_CLOCK);
        capture.setProperty("audio_sha256", audio);
        capture.setProperty("started_at_epoch_ms", Long.toString(clock.millis));
        capture.setProperty("capture_zone", clock.zone.getId());
        capture.setProperty("interrupted", "false");
        writeProperties(file, capture);
        return true;
    }

    private String saveWave(byte[] wave) throws IOException {
        frames(wave);
        String hash = sha256(wave);
        Path file = inputs.resolve(hash + ".wav");
        if (!Files.exists(file)) atomicWrite(file, output -> output.write(wave));
        return hash;
    }

    synchronized Result run(String audio, String model, String build, Decoder decoder) throws IOException {
        Path record = recordPath(audio, model, build);
        if (Files.exists(record)) {
            Result existing = read(record, audio, model, build, true);
            if (existing.decode.failure.isEmpty()) return existing;
        }
        Path wave = inputs.resolve(audio + ".wav");
        byte[] contents = Files.readAllBytes(wave);
        if (!sha256(contents).equals(audio)) throw new InvalidWave();
        int samples = frames(contents);

        write(record, audio, model, build, Decode.pending("interrupted"));
        Decode decode = containsSignal(contents)
                ? decoder.decode(wave, samples / (double) SAMPLE_RATE)
                : Decode.completed("", 0);
        write(record, audio, model, build, decode);
        return new Result(audio, model, build, decode, false);
    }

    synchronized Result deferCaptured(String audio, String model, String build) throws IOException {
        Result result = status(audio, model, build);
        if (result != null && result.decode.failure.isEmpty()) return result;
        Decode decode = Decode.pending("capture_interrupted");
        write(recordPath(audio, model, build), audio, model, build, decode);
        return new Result(audio, model, build, decode, false);
    }

    synchronized Result status(String audio, String model, String build) throws IOException {
        Path record = recordPath(audio, model, build);
        return Files.exists(record) ? read(record, audio, model, build, false) : null;
    }

    private Path recordPath(String audio, String model, String build) {
        if (!audio.matches("[a-f0-9]{64}") || !build.matches("[a-f0-9]{64}") || !model.matches("[a-z]+")) {
            throw new IllegalArgumentException("Invalid replay identity");
        }
        return results.resolve(audio + "-" + model + "-" + build + ".properties");
    }

    private static void write(Path file, String audio, String model, String build, Decode decode) throws IOException {
        Properties record = new Properties();
        record.setProperty("audio_sha256", audio);
        record.setProperty("model", model);
        record.setProperty("model_build", build);
        record.setProperty("state", decode.failure.isEmpty() ? "final" : "pending");
        record.setProperty("reason", decode.failure);
        record.setProperty("text", decode.text);
        record.setProperty("elapsed_ms", Long.toString(decode.millis));
        record.setProperty("model_load_ms", Long.toString(decode.loadMillis));
        record.setProperty("inference_ms", Long.toString(decode.decodeMillis));
        writeProperties(file, record);
    }

    static void writeProperties(Path file, Properties properties) throws IOException {
        atomicWrite(file, output -> properties.store(output, null));
    }

    synchronized CaptureClock captureClock(String audio) throws IOException {
        if (!audio.matches("[a-f0-9]{64}")) throw new IllegalArgumentException("Invalid audio identity");
        Path file = captures.resolve(audio + ".properties");
        if (!Files.isRegularFile(file)) return CaptureClock.UNKNOWN;
        Properties metadata = new Properties();
        try (InputStream input = Files.newInputStream(file)) {
            metadata.load(input);
        }
        String source = metadata.getProperty("source");
        boolean injected = TEST_CLOCK.equals(source);
        if (!audio.equals(metadata.getProperty("audio_sha256"))
                || !("phone_microphone".equals(source) || injected)
                || !"false".equals(metadata.getProperty("interrupted"))) return CaptureClock.UNKNOWN;
        // Legacy clips lack a zone. Keep their audio and receipts, but require a known zone for new proposals.
        try {
            long millis = Long.parseLong(metadata.getProperty("started_at_epoch_ms"));
            ZoneId zone = ZoneId.of(metadata.getProperty("capture_zone", ""));
            return millis > 0 ? new CaptureClock(millis, zone, injected) : CaptureClock.UNKNOWN;
        } catch (DateTimeException | NumberFormatException invalid) {
            return CaptureClock.UNKNOWN;
        }
    }

    private static Result read(Path file, String audio, String model, String build, boolean reused) throws IOException {
        Properties record = new Properties();
        try (InputStream input = Files.newInputStream(file)) {
            record.load(input);
        }
        if (!audio.equals(record.getProperty("audio_sha256")) || !model.equals(record.getProperty("model"))
                || !build.equals(record.getProperty("model_build"))) throw new IOException("Replay record identity mismatch");
        Decode decode;
        if ("final".equals(record.getProperty("state"))) {
            decode = Decode.completed(record.getProperty("text", ""), Long.parseLong(record.getProperty("elapsed_ms")),
                    Long.parseLong(record.getProperty("model_load_ms", "-1")),
                    Long.parseLong(record.getProperty("inference_ms", "-1")));
        } else {
            decode = Decode.pending(record.getProperty("reason", "interrupted"));
        }
        return new Result(audio, model, build, decode, reused);
    }

    interface Writer { void write(OutputStream output) throws IOException; }

    static void atomicWrite(Path target, Writer writer) throws IOException {
        Path staging = Files.createTempFile(target.getParent(), ".replay-", ".part");
        try {
            try (java.io.FileOutputStream output = new java.io.FileOutputStream(staging.toFile())) {
                writer.write(output);
                output.getFD().sync();
            }
            Files.move(staging, target, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(staging);
        }
    }

    private static int frames(byte[] bytes) throws InvalidWave {
        if (bytes.length <= 44 || bytes.length > MAX_WAV_BYTES) throw new InvalidWave();
        ByteBuffer wav = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN);
        if (wav.getInt(0) != 0x46464952 || wav.getInt(4) != bytes.length - 8
                || wav.getInt(8) != 0x45564157 || wav.getInt(12) != 0x20746d66
                || wav.getInt(16) != 16 || wav.getShort(20) != 1 || wav.getShort(22) != 1
                || wav.getInt(24) != SAMPLE_RATE || wav.getInt(28) != SAMPLE_RATE * 2 || wav.getShort(32) != 2
                || wav.getShort(34) != 16 || wav.getInt(36) != 0x61746164
                || wav.getInt(40) != bytes.length - 44 || (bytes.length & 1) != 0) {
            throw new InvalidWave();
        }
        return (bytes.length - 44) / 2;
    }

    static int durationMillis(byte[] bytes) throws InvalidWave {
        return frames(bytes) * 1_000 / SAMPLE_RATE;
    }

    static boolean containsSignal(byte[] bytes) {
        for (int i = 44; i < bytes.length; i++) {
            if (bytes[i] != 0) return true;
        }
        return false;
    }

    private static String sha256(byte[] bytes) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
            StringBuilder hex = new StringBuilder(64);
            for (byte value : digest) hex.append(String.format(Locale.ROOT, "%02x", value & 0xff));
            return hex.toString();
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
