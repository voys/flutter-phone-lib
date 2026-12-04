package org.openvoipalliance.androidphoneintegration.notifications

import android.content.Context
import android.media.*
import android.net.Uri
import android.os.VibrationEffect
import android.os.Vibrator
import android.provider.Settings
import org.openvoipalliance.androidphoneintegration.PIL
import org.openvoipalliance.androidphoneintegration.logWithContext
import org.openvoipalliance.androidphoneintegration.logging.LogLevel
import org.openvoipalliance.androidphoneintegration.logging.LogLevel.ERROR

class IncomingCallRinger(
    private val context: Context,
    private val pil: PIL,
    private val manager: AudioManager,
) : MediaPlayer.OnPreparedListener {

    private var player: MediaPlayer? = null

    private var isVibrating = false

    private val vibrator: Vibrator?
        get() = context.getSystemService(Vibrator::class.java)

    private val handler = AudioFocusHandler()

    private val ringtone: Uri
        get() = when (pil.preferences.useApplicationProvidedRingtone) {
            true -> Uri.parse("android.resource://${context.packageName}/raw/ringtone")
            false -> Settings.System.DEFAULT_RINGTONE_URI
        }

    private val userChoseNoRingtone
        get() = !pil.preferences.useApplicationProvidedRingtone &&
            RingtoneManager.getActualDefaultRingtoneUri(context, RingtoneManager.TYPE_RINGTONE) == null

    private val shouldVibrateWhenRinging
        get() = Settings.System.getInt(context.contentResolver, Settings.System.VIBRATE_WHEN_RINGING, 0) == 1

    /**
     * Starts playing the phone's ringtone and vibrating, as the user's ringer mode and settings ask for.
     */
    fun start() {
        when (manager.ringerMode) {
            AudioManager.RINGER_MODE_SILENT -> {
                log("The user's phone is on silent, not doing anything.")
                return
            }
            AudioManager.RINGER_MODE_VIBRATE -> {
                vibrate()
                return
            }
        }

        if (shouldVibrateWhenRinging) {
            vibrate()
        }

        if (player != null || isStarted) {
            log("The ringtone is already playing, not doing anything.")
            return
        }

        log("Starting ringer: $ringtone")

        val player = MediaPlayer()

        if (player.findRingtone() == null) {
            player.release()
            return
        }

        this.player = player

        requestAudioFocus()

        player.apply {
            applyPreferredOutputDevice()
            setOnPreparedListener(this@IncomingCallRinger)
            setAudioAttributes(ringAttributes)
            isLooping = true
            prepareAsync()
        }
    }

    /**
     * If a bluetooth device is already connected when we start ringing, pin the ringtone to it straight away.
     */
    private fun MediaPlayer.applyPreferredOutputDevice() {
        val bluetoothDevice = manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS).firstOrNull {
            it.type == AudioDeviceInfo.TYPE_BLUETOOTH_SCO || it.type == AudioDeviceInfo.TYPE_BLUETOOTH_A2DP
        } ?: return

        log("Bluetooth device already connected, routing ringtone directly to it: ${bluetoothDevice.productName}")
        setPreferredDevice(bluetoothDevice)
    }

    private val ringAttributes by lazy {
        AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_NOTIFICATION_RINGTONE)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()
    }

    private val audioFocusRequest by lazy {
        AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE).run {
            setAudioAttributes(ringAttributes)
            setAcceptsDelayedFocusGain(false)
            setOnAudioFocusChangeListener(this@IncomingCallRinger.handler)
            build()
        }
    }

    private fun requestAudioFocus() = manager.requestAudioFocus(audioFocusRequest)

    override fun onPrepared(mp: MediaPlayer) {
        try {
            mp.start()
        } catch (e: IllegalStateException) {
            log("Error: ${e.localizedMessage}")
        }
    }

    /**
     * Attempts to intelligently find the correct ringtone to be playing, if none is found,
     * null will be returned.
     */
    private fun MediaPlayer.findRingtone(): MediaPlayer? {
        if (userChoseNoRingtone) {
            log("The user has chosen not to have a ringtone, not playing anything.")
            return null
        }

        try {
            log("Attempting to use the ringtone uri: $ringtone", LogLevel.WARNING)
            setDataSource(context, ringtone)
            return this
        } catch (e: Exception) {
        }

        try {
            log("Unable to use the DEFAULT_RINGTONE_URI, falling back to finding the first stored ringtone")
            RingtoneManager(context).apply {
                setType(RingtoneManager.TYPE_RINGTONE)
            }.let {
                it.cursor
                setDataSource(context, it.getRingtoneUri(0))
            }
            return this
        } catch (e: Exception) {
            log(
                "Unable to find any usable ringtone, we will not be playing anything",
                ERROR,
            )
        }

        return null
    }

    private fun vibrate() {
        if (isVibrating) return

        val vibrator = vibrator?.takeIf { it.hasVibrator() } ?: return

        log("Starting to vibrate")
        vibrator.vibrate(VibrationEffect.createWaveform(VIBRATION_PATTERN, 0), ringAttributes)
        isVibrating = true
    }

    /**
     * Stop playing the phone's ringtone and vibrating.
     */
    fun stop() {
        if (isVibrating) {
            vibrator?.cancel()
            isVibrating = false
        }

        player?.apply {
            log("Stopping ringer")

            // Throws when it hasn't been prepared yet, which releasing still takes care of.
            try {
                stop()
            } catch (e: IllegalStateException) {
                log("Unable to stop ringer: " + e.message, ERROR)
            }

            release()
        }
        player = null
        manager.abandonAudioFocusRequest(audioFocusRequest)
    }

    private val isStarted
        get() = player?.isPlaying ?: false

    private fun log(message: String, level: LogLevel = LogLevel.INFO) =
        logWithContext(message, "INCOMING-CALL-RINGER", level)

    private companion object {
        /** Off, then on, then off again in milliseconds, repeated while ringing. */
        val VIBRATION_PATTERN = longArrayOf(0, 1000, 1000)
    }

    inner class AudioFocusHandler : AudioManager.OnAudioFocusChangeListener {
        override fun onAudioFocusChange(focusChange: Int) {
            log("Received audio focus change event: $focusChange")
        }
    }
}