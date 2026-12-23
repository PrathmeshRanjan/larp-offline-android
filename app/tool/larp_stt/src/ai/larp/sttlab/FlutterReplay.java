package ai.larp.sttlab;

import android.content.Context;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

/** Receipt for the USB-controlled, synthetic Flutter replay. No Qwen or OS action runs here. */
final class FlutterReplay {
    static ReplayStore.Result run(Context context, JSONObject pins, File wave, String savedAudio, String model,
            ReplayStore.CaptureClock clock) throws IOException, JSONException {
        Path root = context.getNoBackupFilesDir().toPath().resolve("flutter-replay");
        ReplayStore store = new ReplayStore(root);
        String audio = savedAudio;
        if (audio == null) {
            try (InputStream input = Files.newInputStream(wave.toPath())) {
                audio = store.save(input);
            }
        }
        store.saveTestCapture(audio, clock);
        ReplayStore.CaptureClock capture = store.captureClock(audio);
        if (!capture.injected) throw new IOException("Missing test capture time");
        int duration = ReplayStore.durationMillis(Files.readAllBytes(root.resolve("audio").resolve(audio + ".wav")));
        NativeDecoder decoder = new NativeDecoder(context, pins, model);
        ReplayStore.Result result = store.run(audio, model, decoder.build(), decoder);
        JSONObject receipt = new JSONObject()
                .put("version", 1)
                .put("audio_sha256", audio)
                .put("started_at_utc_ms", capture.millis)
                .put("capture_zone", capture.zone.getId())
                .put("duration_ms", duration)
                .put("model", model)
                .put("model_build", result.build)
                .put("pending_reason", result.decode.failure)
                .put("text", result.decode.text)
                .put("runner_ms", result.decode.millis)
                .put("model_load_ms", result.decode.loadMillis)
                .put("inference_ms", result.decode.decodeMillis)
                .put("reused", result.reused);
        Path output = Files.createDirectories(root.resolve("handoff"));
        Path destination = output.resolve(wave.getName().replace(".wav", ".json"));
        ReplayStore.atomicWrite(destination, stream -> stream.write(receipt.toString().getBytes(StandardCharsets.UTF_8)));
        return result;
    }
}
