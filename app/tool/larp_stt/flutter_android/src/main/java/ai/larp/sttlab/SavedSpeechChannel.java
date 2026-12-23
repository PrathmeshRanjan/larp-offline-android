package ai.larp.sttlab;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;

/** Bounded, app-local calls to the same pinned decoder used by Speech Lab. */
public final class SavedSpeechChannel {
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();
    private static final AtomicBoolean BUSY = new AtomicBoolean();
    private static final AtomicBoolean RECOVERY_QUEUED = new AtomicBoolean();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    public static void register(Context host, BinaryMessenger messenger) {
        Context context = host.getApplicationContext();
        if (RECOVERY_QUEUED.compareAndSet(false, true)) {
            WORKER.execute(() -> recoverScratch(context.getCacheDir().toPath()));
        }
        new MethodChannel(messenger, "ai.larp/saved_speech").setMethodCallHandler((call, result) -> {
            try {
                switch (call.method) {
                    case "filesDirectory":
                        result.success(context.getFilesDir().getAbsolutePath());
                        break;
                    case "fixtures":
                        result.success(new String(asset(context, "qualification/cases.json"), StandardCharsets.UTF_8));
                        break;
                    case "fixture":
                        String id = call.arguments();
                        if (id == null || !id.matches("[a-z0-9_]{1,40}")) {
                            result.error("invalid_fixture", null, null);
                            break;
                        }
                        result.success(asset(context, "qualification/" + id + ".wav"));
                        break;
                    case "modelBuild":
                        result.success(decoder(context, call.arguments()).build());
                        break;
                    case "decode":
                        start(context, call.argument("model"), call.argument("wave"), result);
                        break;
                    default:
                        result.notImplemented();
                }
            } catch (IOException | IllegalArgumentException | JSONException invalid) {
                result.error("saved_speech_input", null, null);
            }
        });
    }

    private static void recoverScratch(Path cache) {
        // This shell owns these decoder files. The durable fixture and store directories are separate.
        try (DirectoryStream<Path> files = Files.newDirectoryStream(cache, path -> path.getFileName().toString()
                .matches("(?:saved-speech|tara)-[0-9]+\\.wav|replay-[0-9]+\\.(?:stdout|stderr)"))) {
            for (Path path : files) Files.deleteIfExists(path);
        } catch (IOException ignored) {
            // An unavailable cache will also surface as a recoverable decoder failure.
        }
    }

    private static byte[] asset(Context context, String name) throws IOException {
        try (InputStream input = context.getAssets().open(name)) {
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int count; (count = input.read(buffer)) != -1;) {
                if (output.size() + count > 640_044) throw new IOException("Asset too large");
                output.write(buffer, 0, count);
            }
            return output.toByteArray();
        }
    }

    private static NativeDecoder decoder(Context context, String model) throws IOException, JSONException {
        if (!"tara".equals(model) && !"maya".equals(model)) throw new IllegalArgumentException("Unknown speech model");
        JSONObject pins = NativeDecoder.readPins(context);
        return new NativeDecoder(context, pins, model);
    }

    private static void start(Context context, String model, byte[] wave, MethodChannel.Result callback)
            throws IOException, JSONException {
        NativeDecoder decoder = decoder(context, model);
        if (wave == null) throw new IllegalArgumentException("Missing WAV");
        int duration = ReplayStore.durationMillis(wave);
        if (!ReplayStore.containsSignal(wave)) {
            callback.success(result(ReplayStore.Decode.completed("", 0)));
            return;
        }
        if (!BUSY.compareAndSet(false, true)) {
            callback.success(result(ReplayStore.Decode.pending("busy")));
            return;
        }
        WORKER.execute(() -> {
            Path temporary = null;
            ReplayStore.Decode decoded;
            try {
                temporary = Files.createTempFile(context.getCacheDir().toPath(), "saved-speech-", ".wav");
                Files.write(temporary, wave);
                decoded = decoder.decode(temporary, duration / 1000.0);
            } catch (IOException failure) {
                decoded = ReplayStore.Decode.pending("model");
            } finally {
                if (temporary != null) {
                    try {
                        Files.deleteIfExists(temporary);
                    } catch (IOException ignored) {
                        // Temporary input remains only in the app-private cache.
                    }
                }
                BUSY.set(false);
            }
            Map<String, Object> response = result(decoded);
            MAIN.post(() -> callback.success(response));
        });
    }

    private static Map<String, Object> result(ReplayStore.Decode decode) {
        Map<String, Object> fields = new HashMap<>();
        fields.put("text", decode.text);
        fields.put("reason", decode.failure);
        fields.put("runnerMs", decode.millis);
        fields.put("loadMs", decode.loadMillis);
        fields.put("inferenceMs", decode.decodeMillis);
        return fields;
    }
}
