package ai.larp.localspeech

import ai.larp.sttlab.PhoneCaptureChannel
import ai.larp.sttlab.SavedSpeechChannel
import com.friend.ios.reminders.LocalReminderChannel
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/** Isolated Android shell for capture, local speech and reminders. */
class SpeechLabActivity : FlutterActivity() {
    private var phoneCapture: PhoneCaptureChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        phoneCapture = PhoneCaptureChannel(this, messenger)
        SavedSpeechChannel.register(this, messenger)
        LocalReminderChannel.register(this, messenger)
    }

    override fun onResume() {
        super.onResume()
        phoneCapture?.foreground(true)
    }

    override fun onPause() {
        phoneCapture?.foreground(false)
        super.onPause()
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>, grantResults: IntArray) {
        if (phoneCapture?.permissionResult(requestCode, grantResults) != true) {
            super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        }
    }
}
