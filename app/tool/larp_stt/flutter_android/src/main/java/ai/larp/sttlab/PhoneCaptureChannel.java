package ai.larp.sttlab;

import android.Manifest;
import android.app.Activity;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;

import java.io.InputStream;
import java.io.IOException;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Foreground capture for the isolated Flutter lab. Model work starts only after a saved clip is returned. */
public final class PhoneCaptureChannel {
    private static final int MIC_PERMISSION = 174;
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Activity host;
    private final Path root;
    private MethodChannel.Result permissionReply;
    private MicrophoneCapture active;
    private boolean foreground;

    public PhoneCaptureChannel(Activity host, BinaryMessenger messenger) {
        this.host = host;
        root = host.getNoBackupFilesDir().toPath().resolve("phone-captures");
        new MethodChannel(messenger, "ai.larp/phone_capture").setMethodCallHandler((call, reply) -> {
            switch (call.method) {
                case "start" -> requestCapture(reply);
                case "stop" -> {
                    if (active != null) active.stop(false);
                    reply.success(null);
                }
                case "list" -> WORKER.execute(() -> list(reply));
                default -> reply.notImplemented();
            }
        });
    }

    public void foreground(boolean value) {
        foreground = value;
        if (!value && active != null && !active.isStopped()) active.stop(true);
    }

    private void requestCapture(MethodChannel.Result reply) {
        if (!foreground || active != null || permissionReply != null) {
            reply.error("capture_unavailable", null, null);
            return;
        }
        if (host.checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            permissionReply = reply;
            host.requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, MIC_PERMISSION);
            return;
        }
        start(reply);
    }

    public boolean permissionResult(int request, int[] grants) {
        if (request != MIC_PERMISSION) return false;
        MethodChannel.Result reply = permissionReply;
        permissionReply = null;
        if (reply == null) return true;
        if (grants.length > 0 && grants[0] == PackageManager.PERMISSION_GRANTED) {
            // The permission dialog may return before the Activity resumes. A second tap
            // explicitly starts recording after any permission change.
            reply.error("permission_granted", null, null);
        } else {
            reply.error("permission_denied", null, null);
        }
        return true;
    }

    private void start(MethodChannel.Result reply) {
        MicrophoneCapture session = new MicrophoneCapture();
        active = session;
        WORKER.execute(() -> {
            try {
                MicrophoneCapture.Clip clip = session.capture(host.getApplicationContext(), () -> {});
                if (clip.frames == 0) {
                    finish(reply, null, "no_samples");
                    return;
                }
                Path folder = root.resolve(UUID.randomUUID().toString());
                String digest = new ReplayStore(folder).saveMicrophone(
                        clip.samples, clip.frames, clip.startedAtMillis, clip.zone, clip.interrupted);
                finish(reply, read(folder, folder.resolve("captures").resolve(digest + ".properties")), null);
            } catch (IOException | RuntimeException failure) {
                finish(reply, null, "capture_failed");
            }
        });
    }

    private void finish(MethodChannel.Result reply, Map<String, Object> clip, String error) {
        main.post(() -> {
            active = null;
            if (error == null) reply.success(clip);
            else reply.error(error, null, null);
        });
    }

    private void list(MethodChannel.Result reply) {
        List<Map<String, Object>> clips = new ArrayList<>();
        try {
            if (Files.isDirectory(root)) {
                try (DirectoryStream<Path> folders = Files.newDirectoryStream(root)) {
                    for (Path folder : folders) {
                        Path captures = folder.resolve("captures");
                        if (!Files.isDirectory(captures)) continue;
                        try (DirectoryStream<Path> records = Files.newDirectoryStream(captures, "*.properties")) {
                            for (Path record : records) clips.add(read(folder, record));
                        }
                    }
                }
            }
            clips.sort(Comparator.comparingLong(clip -> -(long) clip.get("startedAt")));
            main.post(() -> reply.success(clips));
        } catch (IOException | RuntimeException failure) {
            main.post(() -> reply.error("capture_list_failed", null, null));
        }
    }

    private static Map<String, Object> read(Path folder, Path record) throws IOException {
        Properties fields = new Properties();
        try (InputStream input = Files.newInputStream(record)) {
            fields.load(input);
        }
        String digest = fields.getProperty("audio_sha256", "");
        if (!"phone_microphone".equals(fields.getProperty("source")) || !digest.matches("[a-f0-9]{64}")) {
            throw new IOException("Invalid capture metadata");
        }
        Path wave = folder.resolve("audio").resolve(digest + ".wav");
        if (!Files.isRegularFile(wave)) throw new IOException("Missing capture audio");
        return Map.of(
                "id", "phone-mic-" + folder.getFileName(),
                "path", wave.toString(),
                "digest", digest,
                "startedAt", Long.parseLong(fields.getProperty("started_at_epoch_ms")),
                "zone", fields.getProperty("capture_zone"),
                "interrupted", Boolean.parseBoolean(fields.getProperty("interrupted")));
    }
}
