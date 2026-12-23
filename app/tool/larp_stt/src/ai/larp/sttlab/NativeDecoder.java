package ai.larp.sttlab;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class NativeDecoder implements ReplayStore.Decoder {
    private static final Pattern MODEL_LOAD = Pattern.compile("recognizer created in ([0-9.]+) s");
    private static final Pattern INFERENCE = Pattern.compile("Elapsed seconds: ([0-9.]+) s");
    private final String model;
    private final Path assets;
    private final Path nativeFiles;
    private final Path scratch;
    private final JSONObject pin;

    NativeDecoder(Context context, JSONObject pins, String model) throws JSONException {
        this.model = model;
        pin = pins.getJSONObject("models").getJSONObject(model);
        assets = context.getNoBackupFilesDir().toPath().resolve("models").resolve(model);
        nativeFiles = new File(context.getApplicationInfo().nativeLibraryDir).toPath();
        scratch = context.getCacheDir().toPath();
    }

    String build() throws JSONException {
        return pin.getString("build");
    }

    @Override
    public ReplayStore.Decode decode(Path wave, double seconds) {
        Path output = null;
        Path diagnostics = null;
        Path padded = null;
        Process worker = null;
        try {
            JSONArray files = pin.getJSONArray("files");
            for (int i = 0; i < files.length(); i++) {
                JSONObject file = files.getJSONObject(i);
                Path installed = assets.resolve(file.getString("target"));
                if (!Files.isRegularFile(installed) || Files.size(installed) != file.getLong("bytes")) {
                    return ReplayStore.Decode.pending("missing");
                }
            }
            output = Files.createTempFile(scratch, "replay-", ".stdout");
            diagnostics = Files.createTempFile(scratch, "replay-", ".stderr");
            Path input = wave;
            if (model.equals("tara")) {
                padded = Files.createTempFile(scratch, "tara-", ".wav");
                padToWindow(wave, padded);
                input = padded;
            }
            ProcessBuilder process = new ProcessBuilder(command(input, seconds))
                    .directory(scratch.toFile())
                    .redirectOutput(output.toFile())
                    .redirectError(diagnostics.toFile());
            process.environment().put("LD_LIBRARY_PATH", nativeFiles.toString());
            long start = System.nanoTime();
            worker = process.start();
            worker.getOutputStream().close();
            if (!worker.waitFor(120, TimeUnit.SECONDS)) {
                return ReplayStore.Decode.pending("timeout");
            }
            if (worker.exitValue() != 0 || Files.size(output) > 1_048_576) {
                return ReplayStore.Decode.pending("model");
            }
            String stdout = new String(Files.readAllBytes(output), StandardCharsets.UTF_8);
            String log = Files.size(diagnostics) <= 1_048_576
                    ? stdout + new String(Files.readAllBytes(diagnostics), StandardCharsets.UTF_8) : stdout;
            long elapsed = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - start);
            String text = sherpaText(stdout);
            // Sherpa cannot select Tara's mixed-code mode, so Hindi arrives in Devanagari. Write it the way
            // Hinglish is typed ("do ghante baad"); the Romanizer version is part of Tara's build identity.
            if (model.equals("tara")) text = Romanizer.romanize(text);
            return ReplayStore.Decode.completed(text, elapsed, millis(log, MODEL_LOAD), millis(log, INFERENCE));
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            return ReplayStore.Decode.pending("interrupted");
        } catch (IOException | JSONException failure) {
            return ReplayStore.Decode.pending("model");
        } finally {
            if (worker != null && worker.isAlive()) {
                worker.destroyForcibly();
                boolean interrupted = false;
                while (worker.isAlive()) {
                    try {
                        worker.waitFor();
                    } catch (InterruptedException waiting) {
                        interrupted = true;
                    }
                }
                if (interrupted) Thread.currentThread().interrupt();
            }
            if (padded != null) {
                try {
                    Files.deleteIfExists(padded);
                } catch (IOException ignored) {
                    // The padded copy stays in this app's cache until Android reclaims it.
                }
            }
            if (output != null) {
                try {
                    Files.deleteIfExists(output);
                } catch (IOException ignored) {
                    // Temporary output stays in this app's cache until Android reclaims it.
                }
            }
            if (diagnostics != null) {
                try {
                    Files.deleteIfExists(diagnostics);
                } catch (IOException ignored) {
                    // These temporary diagnostics are never written to the replay receipt.
                }
            }
        }
    }

    private static long millis(String output, Pattern pattern) {
        Matcher match = pattern.matcher(output);
        return match.find() ? Math.round(Double.parseDouble(match.group(1)) * 1_000) : -1;
    }

    private List<String> command(Path wave, double seconds) {
        List<String> args = new ArrayList<>();
        if (model.equals("tara")) {
            // The clip arrives already padded with silence to the 30-second window (see padToWindow).
            int tail = 300;
            Collections.addAll(args, nativeFiles.resolve("libsherpa_runner.so").toString(),
                    "--num-threads=2", "--provider=cpu", "--print-args=false", "--model-type=whisper",
                    "--whisper-encoder=" + assets.resolve("tara-encoder.int8.onnx"),
                    "--whisper-decoder=" + assets.resolve("tara-decoder.int8.onnx"),
                    "--tokens=" + assets.resolve("tara-tokens.txt"),
                    "--whisper-language=", "--whisper-task=transcribe",
                    "--whisper-tail-paddings=" + tail, wave.toString());
        } else {
            Collections.addAll(args, nativeFiles.resolve("libsherpa_runner.so").toString(),
                    "--num-threads=2", "--provider=cpu", "--sample-rate=16000", "--feat-dim=80", "--print-args=false",
                    "--qwen3-asr-conv-frontend=" + assets.resolve("conv_frontend.onnx"),
                    "--qwen3-asr-encoder=" + assets.resolve("encoder.int8.onnx"),
                    "--qwen3-asr-decoder=" + assets.resolve("decoder.int8.onnx"),
                    "--qwen3-asr-tokenizer=" + assets.resolve("tokenizer"),
                    "--qwen3-asr-max-new-tokens=512", "--qwen3-asr-hotwords=style: mixed", wave.toString());
        }
        return args;
    }

    /**
     * Sherpa caps Whisper output at roughly six tokens per second of the input audio, and Devanagari costs
     * several byte-level tokens per character: on the Nothing A142 a 2.2-second "मुझे दो घंटे बाद दवाई लेनी
     * है" stopped at "मुझे दो घं". Its tail-padding option does not raise the cap, so this writes a copy of the
     * canonical 16 kHz mono PCM16 clip with real silence appended up to Whisper's 30-second window.
     */
    static void padToWindow(Path wave, Path target) throws IOException {
        byte[] source = Files.readAllBytes(wave);
        if (source.length < 44) throw new IOException("Short WAV");
        int window = 30 * 16_000 * 2;
        int data = source.length - 44;
        int total = Math.max(data, window);
        java.nio.ByteBuffer out = java.nio.ByteBuffer.allocate(44 + total).order(java.nio.ByteOrder.LITTLE_ENDIAN);
        out.put(source, 0, 40);
        out.putInt(total);
        out.put(source, 44, data);
        out.putInt(4, 36 + total);
        Files.write(target, out.array());
    }

    private static String sherpaText(String stdout) throws JSONException {
        List<String> segments = new ArrayList<>();
        for (String line : stdout.split("\\R")) {
            String candidate = line.trim();
            if (!candidate.startsWith("{")) continue;
            JSONObject result = new JSONObject(candidate);
            if (result.has("text")) segments.add(result.getString("text"));
        }
        if (segments.isEmpty()) throw new JSONException("Missing Sherpa result");
        return String.join(" ", segments).trim();
    }

    static JSONObject readPins(Context context) throws IOException, JSONException {
        try (InputStream input = context.getAssets().open("model-lock.json")) {
            ByteArrayOutputStream contents = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            int count;
            while ((count = input.read(buffer)) != -1) contents.write(buffer, 0, count);
            return new JSONObject(new String(contents.toByteArray(), StandardCharsets.UTF_8));
        }
    }
}
