package ai.larp.sttlab;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.WindowInsets;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.time.DateTimeException;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

public final class ReplayActivity extends Activity {
    private static final int PICK_WAVE = 1;
    private static final int ASK_MICROPHONE = 2;
    private static final DateTimeFormatter CLOCK = DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm:ss", Locale.ROOT);
    /** Debug-only launch extras: a WAV in this app's files/inbox and an optional local test capture time. */
    static final String EXTRA_TEST_WAV = "ai.larp.sttlab.TEST_WAV";
    static final String EXTRA_TEST_CLOCK = "ai.larp.sttlab.TEST_CAPTURE_LOCAL";
    static final String EXTRA_BRIDGE_MODEL = "ai.larp.sttlab.TEST_FLUTTER_MODEL";
    static final String EXTRA_BRIDGE_AUDIO = "ai.larp.sttlab.TEST_FLUTTER_AUDIO";
    private static final ExecutorService jobs = Executors.newSingleThreadExecutor();
    /** Incremented for every job the user starts; a structuring run only paints the screen if it is still the latest. */
    private final AtomicInteger generation = new AtomicInteger();
    private Spinner models;
    private TextView status;
    private Button record;
    private Button saved;
    private Button clear;
    private Button quiet;
    private Button importWave;
    private Button retry;
    private Button review;
    private Button retryStructure;
    private ReplayStore store;
    private StructureStore structures;
    private JSONObject pins;
    private SharedPreferences selection;
    private MicrophoneCapture capture;
    private boolean visible;
    private ReminderReview reminderReview;
    private ReplayStore.Result reviewedTranscript;
    private StructureStore.Record reviewedStructure;

    @Override
    public void onCreate(Bundle state) {
        super.onCreate(state);
        ScrollView scroll = new ScrollView(this);
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        int padding = Math.round(20 * getResources().getDisplayMetrics().density);
        page.setPadding(padding, padding, padding, padding);
        scroll.addView(page);
        setContentView(scroll);
        if (Build.VERSION.SDK_INT >= 30) {
            scroll.setOnApplyWindowInsetsListener((view, insets) -> {
                android.graphics.Insets bars = insets.getInsets(WindowInsets.Type.systemBars());
                view.setPadding(bars.left, bars.top, bars.right, bars.bottom);
                return insets;
            });
        }

        TextView title = new TextView(this);
        title.setText(R.string.app_name);
        title.setTextSize(25);
        page.addView(title);
        TextView intro = new TextView(this);
        intro.setText(R.string.intro);
        page.addView(intro);

        models = new Spinner(this);
        models.setContentDescription(getString(R.string.model));
        ArrayAdapter<String> choices = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item,
                new String[]{getString(R.string.tara), getString(R.string.maya)});
        choices.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        models.setAdapter(choices);
        page.addView(models);

        record = button(page, R.string.record_mic, this::toggleRecording);
        saved = button(page, R.string.transcribe_saved, () -> submit(null, null,
                selection.getString("audio", null), selectedModel(), null));
        saved.setEnabled(false);
        clear = button(page, R.string.clear_fixture, () -> submit("reminder.wav", null, null, selectedModel(), null));
        quiet = button(page, R.string.quiet_fixture, () -> submit("silence.wav", null, null, selectedModel(), null));
        importWave = button(page, R.string.import_wav, () -> {
            Intent chooser = new Intent(Intent.ACTION_OPEN_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE).setType("audio/*")
                    .putExtra(Intent.EXTRA_LOCAL_ONLY, true);
            startActivityForResult(chooser, PICK_WAVE);
        });
        retry = button(page, R.string.retry, () -> submit(null, null,
                selection.getString("audio", null), selection.getString("model", "tara"), null));
        retry.setVisibility(View.GONE);
        retryStructure = button(page, R.string.retry_structuring, this::retryStructuring);
        retryStructure.setVisibility(View.GONE);
        review = button(page, R.string.reminder_review_button,
                () -> reminderReview.open(reviewedTranscript, reviewedStructure));
        review.setVisibility(View.GONE);

        status = new TextView(this);
        status.setTextIsSelectable(true);
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        page.addView(status);
        try {
            store = new ReplayStore(getNoBackupFilesDir().toPath().resolve("replay"));
            structures = new StructureStore(getNoBackupFilesDir().toPath().resolve("replay"));
            pins = NativeDecoder.readPins(this);
            selection = getPreferences(MODE_PRIVATE);
            reminderReview = new ReminderReview(this);
            restore();
            if (state == null) submitTestLaunch(getIntent());
        } catch (IOException | JSONException failure) {
            busy(true);
            status.setText(R.string.setup_error);
        }
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == PICK_WAVE && result == RESULT_OK && data != null && data.getData() != null) {
            askTestClock(data.getData());
        }
    }

    @Override
    protected void onStart() {
        super.onStart();
        visible = true;
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (reminderReview != null) reminderReview.reconcile();
    }

    @Override
    protected void onStop() {
        visible = false;
        if (capture != null && !capture.isStopped()) capture.stop(true);
        super.onStop();
    }

    @Override
    public void onRequestPermissionsResult(int request, String[] permissions, int[] result) {
        super.onRequestPermissionsResult(request, permissions, result);
        if (request != ASK_MICROPHONE) return;
        busy(false);
        if (result.length == 0 || result[0] != PackageManager.PERMISSION_GRANTED) {
            status.setText(R.string.mic_denied);
        } else if (visible) {
            toggleRecording();
        } else {
            status.setText(R.string.mic_ready);
        }
    }

    private void toggleRecording() {
        if (capture != null) {
            capture.stop(false);
            record.setEnabled(false);
            status.setText(R.string.running);
            return;
        }
        if (!visible) return;
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            busy(true);
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, ASK_MICROPHONE);
            return;
        }
        String model = selectedModel();
        MicrophoneCapture session = new MicrophoneCapture();
        capture = session;
        busy(true);
        retry.setVisibility(View.GONE);
        retryStructure.setVisibility(View.GONE);
        record.setText(R.string.stop_recording);
        record.setEnabled(true);
        status.setText(R.string.starting_mic);
        int job = generation.incrementAndGet();
        jobs.execute(() -> captureClip(session, model, job));
    }

    private void captureClip(MicrophoneCapture session, String model, int job) {
        MicrophoneCapture.Clip clip;
        try {
            clip = session.capture(this, () -> runOnUiThread(() -> {
                if (capture == session && visible && !session.isStopped()) status.setText(R.string.recording);
            }));
        } catch (IOException | RuntimeException failure) {
            finishCapture(() -> status.setText(R.string.mic_unavailable), true);
            return;
        }
        if (clip.frames == 0) {
            finishCapture(() -> status.setText(R.string.no_recording), true);
            return;
        }
        runOnUiThread(() -> {
            record.setEnabled(false);
            status.setText(R.string.running);
        });
        try {
            String audio = store.saveMicrophone(clip.samples, clip.frames, clip.startedAtMillis, clip.zone, clip.interrupted);
            ReplayStore.Result result = processSaved(audio, model, clip.interrupted);
            boolean structuring = structurable(result);
            // Keep the controls busy while the language model runs so no second job queues behind it unseen.
            finishCapture(() -> show(result, null, structuring), !structuring);
            structureAndShow(result, job);
        } catch (IOException | JSONException failure) {
            finishCapture(() -> status.setText(R.string.could_not_save), true);
        }
    }

    private void finishCapture(Runnable result, boolean release) {
        render(() -> {
            capture = null;
            record.setText(R.string.record_mic);
            result.run();
        }, release);
    }

    private Button button(LinearLayout page, int text, Runnable action) {
        Button button = new Button(this);
        button.setText(text);
        button.setOnClickListener(view -> action.run());
        page.addView(button);
        return button;
    }

    private String selectedModel() {
        return models.getSelectedItemPosition() == 0 ? "tara" : "maya";
    }

    private void restore() {
        busy(true);
        jobs.execute(() -> {
            String audio = selection.getString("audio", null);
            String model = selection.getString("model", "tara");
            try {
                NativeDecoder decoder = new NativeDecoder(this, pins, model);
                String build = decoder.build();
                ReplayStore.Result result = audio == null ? null : store.status(audio, model, build);
                StructureStore.Record structure = result != null && structurable(result)
                        ? structures.status(audio, build, new QwenRunner(this, pins).build(), store.captureClock(audio)) : null;
                render(() -> {
                    models.setSelection(model.equals("tara") ? 0 : 1);
                    if (audio != null) {
                        show(result != null ? result : new ReplayStore.Result(
                                audio, model, build, ReplayStore.Decode.pending("interrupted"), false), structure, false);
                    }
                });
            } catch (IOException | JSONException failure) {
                render(() -> status.setText(R.string.could_not_save));
            }
        });
    }

    /**
     * Imported clips have no recording time, so the lab cannot schedule them. This asks for a test capture
     * clock (prefilled with now) so an imported WAV can be scheduled like a recording started then.
     */
    private void askTestClock(Uri uri) {
        EditText time = new EditText(this);
        time.setSingleLine(true);
        ZoneId zone = ZoneId.systemDefault();
        time.setText(CLOCK.format(LocalDateTime.now(zone)));
        time.setContentDescription(getString(R.string.test_clock_title));
        AlertDialog dialog = new AlertDialog.Builder(this).setTitle(R.string.test_clock_title)
                .setMessage(R.string.test_clock_message).setView(time)
                .setPositiveButton(R.string.test_clock_use, null)
                .setNegativeButton(R.string.test_clock_none, (d, w) -> submit(null, uri, null, selectedModel(), null))
                .create();
        dialog.setOnShowListener(ignored -> dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
            ReplayStore.CaptureClock clock = parseTestClock(time.getText().toString(), zone);
            if (clock == null) {
                time.setError(getString(R.string.test_clock_bad));
                return;
            }
            dialog.dismiss();
            submit(null, uri, null, selectedModel(), clock);
        }));
        dialog.show();
    }

    /** Local "uuuu-MM-dd HH:mm:ss" in the chosen capture zone, or null when invalid or ambiguous. */
    private static ReplayStore.CaptureClock parseTestClock(String text, ZoneId zone) {
        try {
            LocalDateTime local = LocalDateTime.parse(text.trim(), CLOCK);
            List<ZoneOffset> offsets = zone.getRules().getValidOffsets(local);
            if (offsets.size() != 1) return null;
            long millis = local.toInstant(offsets.get(0)).toEpochMilli();
            return millis > 0 ? new ReplayStore.CaptureClock(millis, zone, true) : null;
        } catch (DateTimeException invalid) {
            return null;
        }
    }

    /**
     * Debug builds only: replays files/inbox/&lt;name&gt; with an optional test clock, so a host script can run a
     * fixture without touching the screen. Only this app can write its private inbox.
     */
    private void submitTestLaunch(Intent intent) {
        if (intent == null || (getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) == 0) return;
        String name = intent.getStringExtra(EXTRA_TEST_WAV);
        if (name == null || !name.matches("[A-Za-z0-9._-]{1,64}\\.wav")) return;
        File wave = new File(new File(getFilesDir(), "inbox"), name);
        String local = intent.getStringExtra(EXTRA_TEST_CLOCK);
        ReplayStore.CaptureClock clock = local == null ? null : parseTestClock(local, ZoneId.systemDefault());
        if (local != null && clock == null) {
            status.setText(R.string.test_clock_bad);
            return;
        }
        String bridgeModel = intent.getStringExtra(EXTRA_BRIDGE_MODEL);
        if (bridgeModel != null) {
            String savedAudio = intent.getStringExtra(EXTRA_BRIDGE_AUDIO);
            if (clock != null && name.matches("flutter-[a-f0-9]{32}\\.wav")
                    && (bridgeModel.equals("tara") || bridgeModel.equals("maya"))
                    && (savedAudio == null ? wave.isFile() : savedAudio.matches("[a-f0-9]{64}"))) {
                submitFlutterReplay(wave, savedAudio, bridgeModel, clock);
            }
            return;
        }
        if (!wave.isFile()) {
            status.setText(R.string.could_not_save);
            return;
        }
        submit(null, Uri.fromFile(wave), null, selectedModel(), clock);
    }

    private void submitFlutterReplay(File wave, String savedAudio, String model, ReplayStore.CaptureClock clock) {
        busy(true);
        jobs.execute(() -> {
            try {
                ReplayStore.Result result = FlutterReplay.run(this, pins, wave, savedAudio, model, clock);
                render(() -> {
                    show(result, null, false);
                    // The Flutter replay harness retries this clip with the same saved capture clock.
                    retry.setVisibility(View.GONE);
                });
            } catch (IOException | JSONException failure) {
                render(() -> status.setText(R.string.could_not_save));
            }
        });
    }

    /** The clip's test capture time for display, or null when it has a real or no capture clock. */
    private String testClockLabel(String audio) {
        try {
            if (audio == null) return null;
            ReplayStore.CaptureClock clock = store.captureClock(audio);
            return clock.injected ? CLOCK.format(Instant.ofEpochMilli(clock.millis).atZone(clock.zone)) : null;
        } catch (IOException | IllegalArgumentException unreadable) {
            return null;
        }
    }

    private void submit(String fixture, Uri uri, String existingAudio, String model, ReplayStore.CaptureClock testClock) {
        busy(true);
        status.setText(R.string.running);
        retry.setVisibility(View.GONE);
        retryStructure.setVisibility(View.GONE);
        int job = generation.incrementAndGet();
        jobs.execute(() -> {
            try {
                String audio = existingAudio;
                if (audio == null) {
                    try (InputStream stream = uri == null ? getAssets().open(fixture)
                            : getContentResolver().openInputStream(uri)) {
                        if (stream == null) throw new IOException("No audio stream");
                        audio = store.save(stream);
                    }
                    if (testClock != null) store.saveTestCapture(audio, testClock);
                }
                ReplayStore.Result result = processSaved(audio, model, false);
                boolean structuring = structurable(result);
                render(() -> show(result, null, structuring), !structuring);
                structureAndShow(result, job);
            } catch (ReplayStore.InvalidWave invalid) {
                render(() -> status.setText(R.string.invalid_audio));
            } catch (IOException | JSONException | SecurityException failure) {
                render(() -> status.setText(R.string.could_not_save));
            }
        });
    }

    private void retryStructuring() {
        ReplayStore.Result result = reviewedTranscript;
        if (result == null || !structurable(result)) return;
        busy(true);
        retryStructure.setVisibility(View.GONE);
        status.setText(R.string.reminder_structuring);
        int job = generation.incrementAndGet();
        jobs.execute(() -> {
            try {
                structureAndShow(result, job);
            } catch (IOException | JSONException failure) {
                render(() -> status.setText(R.string.could_not_save));
            }
        });
    }

    private ReplayStore.Result processSaved(String audio, String model, boolean interrupted)
            throws IOException, JSONException {
        if (!selection.edit().putString("audio", audio).putString("model", model).commit()) {
            throw new IOException("Could not save replay selection");
        }
        NativeDecoder decoder = new NativeDecoder(this, pins, model);
        String build = decoder.build();
        return interrupted ? store.deferCaptured(audio, model, build) : store.run(audio, model, build, decoder);
    }

    /** A final, non-empty transcript can be structured when the lab build pins the language model. */
    private boolean structurable(ReplayStore.Result result) {
        return result.decode.failure.isEmpty() && !result.decode.text.isEmpty() && QwenRunner.pinned(pins);
    }

    /** Runs on the jobs thread after the transcript is shown. The structure record is cached per clip and build. */
    private void structureAndShow(ReplayStore.Result result, int job) throws IOException, JSONException {
        if (!structurable(result)) return;
        QwenRunner runner = new QwenRunner(this, pins);
        ReplayStore.CaptureClock clock = store.captureClock(result.audio);
        StructureStore.Record structure = structures.run(result.audio, result.build, result.decode.text, clock.millis,
                clock.zone, runner.build(), runner);
        // A newer job owns the screen; its own render will release the controls.
        if (generation.get() != job) return;
        render(() -> show(result, structure, false), true);
    }

    private void render(Runnable action) {
        render(action, true);
    }

    private void render(Runnable action, boolean release) {
        runOnUiThread(() -> {
            if (isDestroyed() || isFinishing()) return;
            if (release) busy(false);
            action.run();
        });
    }

    private void busy(boolean busy) {
        models.setEnabled(!busy);
        record.setEnabled(!busy);
        saved.setEnabled(!busy && selection != null && selection.contains("audio"));
        clear.setEnabled(!busy);
        quiet.setEnabled(!busy);
        importWave.setEnabled(!busy);
        retry.setEnabled(!busy);
        retryStructure.setEnabled(!busy);
        review.setEnabled(!busy);
    }

    private void show(ReplayStore.Result result, StructureStore.Record structure, boolean structuring) {
        ReplayStore.Decode decode = result.decode;
        reviewedTranscript = result;
        reviewedStructure = structure;
        review.setVisibility(View.GONE);
        retryStructure.setVisibility(View.GONE);
        if (!decode.failure.isEmpty()) {
            int reason;
            switch (decode.failure) {
                case "missing": reason = R.string.missing_assets; break;
                case "timeout": reason = R.string.timeout; break;
                case "interrupted": reason = R.string.interrupted; break;
                case "capture_interrupted": reason = R.string.capture_interrupted; break;
                default: reason = R.string.model_error;
            }
            status.setText(getString(R.string.pending, getString(reason)));
            retry.setVisibility(View.VISIBLE);
            return;
        }
        retry.setVisibility(View.GONE);
        String text = decode.text.isEmpty() ? getString(R.string.no_speech)
                : getString(R.string.final_text, decode.text);
        if (decode.millis > 0) text += "\n" + getString(R.string.model_time, decode.millis / 1000.0);
        if (result.reused) text += "\n" + getString(R.string.reused);
        String clock = testClockLabel(result.audio);
        if (clock != null) text += "\n" + getString(R.string.test_clock_status, clock);
        if (structuring) {
            text += "\n\n" + getString(R.string.reminder_structuring);
        } else if (structure != null && structure.pending()) {
            text += "\n\n" + getString(R.string.reminder_pending_structure,
                    getString(ReminderReview.pendingReason(structure.reason)));
            retryStructure.setVisibility(View.VISIBLE);
        } else if (structure != null && structure.proposal() == null) {
            text += "\n\n" + getString(R.string.reminder_abstained, getString(ReminderReview.abstainReason(structure.reason)));
            if (structure.elapsedMillis > 0) text += "\n" + getString(R.string.structure_time, structure.elapsedMillis / 1000.0);
        } else if (structure != null) {
            text += "\n\n" + getString(R.string.reminder_ready);
            if (structure.elapsedMillis > 0) text += "\n" + getString(R.string.structure_time, structure.elapsedMillis / 1000.0);
            review.setVisibility(View.VISIBLE);
        }
        status.setText(text);
    }
}
