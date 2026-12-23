package ai.larp.sttlab;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.TimeUnit;

/**
 * Runs the pinned llama.cpp completion binary on a prompt file with the reminder grammar.
 * Mirrors {@link NativeDecoder}: pinned files are size-checked, the process is bounded by a timeout,
 * and every failure becomes a retryable pending reason instead of an exception.
 */
final class QwenRunner implements StructureStore.Runner {
    static final String MODEL = "qwen";
    private static final String GRAMMAR_ASSET = "reminder.gbnf";
    private static final long TIMEOUT_SECONDS = 240;
    private static final long MAX_STDOUT_BYTES = 65_536;
    private final Context context;
    private final JSONObject pin;
    private final Path assets;
    private final Path nativeFiles;
    private final Path scratch;

    QwenRunner(Context context, JSONObject pins) throws JSONException {
        this.context = context.getApplicationContext();
        pin = pins.getJSONObject("models").getJSONObject(MODEL);
        assets = context.getNoBackupFilesDir().toPath().resolve("models").resolve(MODEL);
        nativeFiles = new File(context.getApplicationInfo().nativeLibraryDir).toPath();
        scratch = context.getCacheDir().toPath();
    }

    String build() throws JSONException {
        return pin.getString("build");
    }

    static boolean pinned(JSONObject pins) {
        return pins.optJSONObject("models") != null && pins.optJSONObject("models").has(MODEL);
    }

    @Override
    public StructureStore.Output run(String prompt) {
        Path promptFile = null;
        Path output = null;
        Path errors = null;
        Process worker = null;
        try {
            JSONArray files = pin.getJSONArray("files");
            Path weights = null;
            for (int i = 0; i < files.length(); i++) {
                JSONObject file = files.getJSONObject(i);
                Path installed = assets.resolve(file.getString("target"));
                if (!Files.isRegularFile(installed) || Files.size(installed) != file.getLong("bytes")) {
                    return StructureStore.Output.pending("missing");
                }
                if (installed.toString().endsWith(".gguf")) weights = installed;
            }
            if (weights == null) return StructureStore.Output.pending("missing");
            Path grammar = grammar();
            promptFile = Files.createTempFile(scratch, "prompt-", ".txt");
            Files.write(promptFile, prompt.getBytes(StandardCharsets.UTF_8));
            output = Files.createTempFile(scratch, "structure-", ".stdout");
            errors = Files.createTempFile(scratch, "structure-", ".stderr");
            ProcessBuilder process = new ProcessBuilder(command(weights, promptFile, grammar))
                    .directory(scratch.toFile())
                    .redirectOutput(output.toFile())
                    .redirectError(errors.toFile());
            process.environment().put("LD_LIBRARY_PATH", nativeFiles.toString());
            // ggml picks the best libggml-cpu-android_* variant for this CPU from this directory.
            process.environment().put("GGML_BACKEND_PATH", nativeFiles.toString());
            long start = System.nanoTime();
            worker = process.start();
            worker.getOutputStream().close();
            if (!worker.waitFor(TIMEOUT_SECONDS, TimeUnit.SECONDS)) {
                return StructureStore.Output.pending("timeout");
            }
            if (worker.exitValue() != 0 || Files.size(output) > MAX_STDOUT_BYTES) {
                Log.w("LarpStructurer", "Runner exit " + worker.exitValue() + ": " + tail(errors));
                return StructureStore.Output.pending("model");
            }
            String stdout = new String(Files.readAllBytes(output), StandardCharsets.UTF_8);
            return StructureStore.Output.completed(stdout, TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - start));
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            return StructureStore.Output.pending("interrupted");
        } catch (IOException | JSONException failure) {
            return StructureStore.Output.pending("model");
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
            for (Path temporary : new Path[]{promptFile, output, errors}) {
                if (temporary == null) continue;
                try {
                    Files.deleteIfExists(temporary);
                } catch (IOException ignored) {
                    // Temporary files stay in this app's cache until Android reclaims them.
                }
            }
        }
    }

    /** Copies the APK's grammar into the cache once per structurer version so the binary can read it by path. */
    private Path grammar() throws IOException {
        Path target = scratch.resolve("reminder-v" + ReminderStructurer.VERSION + ".gbnf");
        if (Files.isRegularFile(target)) return target;
        Path staging = Files.createTempFile(scratch, "grammar-", ".part");
        try (InputStream input = context.getAssets().open(GRAMMAR_ASSET)) {
            Files.copy(input, staging, StandardCopyOption.REPLACE_EXISTING);
            Files.move(staging, target, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(staging);
        }
        return target;
    }

    private List<String> command(Path weights, Path promptFile, Path grammar) {
        List<String> args = new ArrayList<>();
        Collections.addAll(args, nativeFiles.resolve("libqwen_runner.so").toString(),
                "-m", weights.toString(), "-f", promptFile.toString(), "--grammar-file", grammar.toString(),
                "-n", "200", "-c", "2048", "-t", "4", "--temp", "0", "--seed", "1",
                "-no-cnv", "--no-display-prompt", "--no-warmup", "--simple-io");
        return args;
    }

    private static String tail(Path errors) {
        try {
            byte[] bytes = Files.readAllBytes(errors);
            int from = Math.max(0, bytes.length - 512);
            return new String(bytes, from, bytes.length - from, StandardCharsets.UTF_8).replaceAll("\\s+", " ");
        } catch (IOException unreadable) {
            return "";
        }
    }
}
