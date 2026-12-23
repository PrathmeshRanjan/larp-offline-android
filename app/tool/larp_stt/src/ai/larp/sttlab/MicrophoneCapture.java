package ai.larp.sttlab;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Build;
import android.os.SystemClock;

import java.io.IOException;
import java.time.ZoneId;

/** One bounded foreground recording. The worker alone owns the AudioRecord. */
final class MicrophoneCapture {
    private static final int READ_FRAMES = 1024;

    static final class Clip {
        final short[] samples;
        final int frames;
        final long startedAtMillis;
        final ZoneId zone;
        final boolean interrupted;

        Clip(short[] samples, int frames, long startedAtMillis, ZoneId zone, boolean interrupted) {
            this.samples = samples;
            this.frames = frames;
            this.startedAtMillis = startedAtMillis;
            this.zone = zone;
            this.interrupted = interrupted;
        }
    }

    private volatile boolean stopped;
    private volatile boolean interrupted;

    void stop(boolean dueToInterruption) {
        if (dueToInterruption) interrupted = true;
        stopped = true;
    }

    boolean isStopped() {
        return stopped;
    }

    Clip capture(Context context, Runnable onStarted) throws IOException {
        AudioManager audio = context.getSystemService(AudioManager.class);
        AudioDeviceInfo microphone = null;
        for (AudioDeviceInfo input : audio.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
            if (input.getType() == AudioDeviceInfo.TYPE_BUILTIN_MIC) {
                microphone = input;
                break;
            }
        }
        int minimumBytes = AudioRecord.getMinBufferSize(ReplayStore.SAMPLE_RATE,
                AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
        if (microphone == null || minimumBytes <= 0) throw new IOException("No supported built-in microphone");

        AudioRecord.Builder builder = new AudioRecord.Builder().setAudioSource(MediaRecorder.AudioSource.MIC)
                .setAudioFormat(new AudioFormat.Builder().setSampleRate(ReplayStore.SAMPLE_RATE)
                        .setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                        .setEncoding(AudioFormat.ENCODING_PCM_16BIT).build())
                .setBufferSizeInBytes(Math.max(minimumBytes, 4 * READ_FRAMES));
        if (Build.VERSION.SDK_INT >= 30) builder.setPrivacySensitive(true);
        AudioRecord recorder = builder.build();
        try {
            if (stopped) return new Clip(new short[0], 0, 0, ZoneId.systemDefault(), interrupted);
            if (recorder.getState() != AudioRecord.STATE_INITIALIZED || recorder.getSampleRate() != ReplayStore.SAMPLE_RATE
                    || !recorder.setPreferredDevice(microphone)) {
                throw new IOException("Could not prepare the built-in microphone");
            }
            recorder.startRecording();
            if (recorder.getRecordingState() != AudioRecord.RECORDSTATE_RECORDING) {
                throw new IOException("Could not start the built-in microphone");
            }
            long start = System.currentTimeMillis();
            ZoneId zone = ZoneId.systemDefault();
            long deadline = SystemClock.elapsedRealtime() + 20_000;
            short[] samples = new short[ReplayStore.MAX_FRAMES];
            int frames = 0;
            onStarted.run();
            while (!stopped && frames < samples.length && SystemClock.elapsedRealtime() < deadline) {
                int read = recorder.read(samples, frames, Math.min(READ_FRAMES, samples.length - frames),
                        AudioRecord.READ_NON_BLOCKING);
                if (read == 0) {
                    SystemClock.sleep(10);
                } else if (read < 0 || !usesBuiltInMic(recorder) || isSilenced(recorder)) {
                    interrupted = true;
                    break;
                } else {
                    frames += read;
                }
            }
            return new Clip(samples, frames, start, zone, interrupted);
        } finally {
            try {
                if (recorder.getRecordingState() == AudioRecord.RECORDSTATE_RECORDING) recorder.stop();
            } catch (IllegalStateException stoppedByAndroid) {
                // Release the device and keep the samples that were already captured.
            } finally {
                recorder.release();
            }
        }
    }

    private static boolean isSilenced(AudioRecord recorder) {
        android.media.AudioRecordingConfiguration config = recorder.getActiveRecordingConfiguration();
        return config != null && config.isClientSilenced();
    }

    private static boolean usesBuiltInMic(AudioRecord recorder) {
        AudioDeviceInfo route = recorder.getRoutedDevice();
        return route != null && route.getType() == AudioDeviceInfo.TYPE_BUILTIN_MIC;
    }
}
