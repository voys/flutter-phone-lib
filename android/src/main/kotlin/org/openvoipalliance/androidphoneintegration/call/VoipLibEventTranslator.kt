package org.openvoipalliance.androidphoneintegration.call

import android.annotation.SuppressLint
import org.linphone.core.AudioDevice
import org.linphone.core.Reason
import org.openvoipalliance.androidphoneintegration.PIL
import org.openvoipalliance.androidphoneintegration.events.Event.CallSessionEvent.*
import org.openvoipalliance.androidphoneintegration.events.Event.CallSessionEvent.AttendedTransferEvent.*
import org.openvoipalliance.androidphoneintegration.events.EventsManager
import org.openvoipalliance.androidphoneintegration.helpers.identifier
import org.openvoipalliance.androidphoneintegration.log
import org.openvoipalliance.voiplib.model.Call
import org.openvoipalliance.voiplib.repository.initialize.CallListener

/**
 * Responsible for taking regular VoipLib events and translating them into a PIL Event.
 *
 */
internal class VoipLibEventTranslator(
    private val pil: PIL,
    private val calls: Calls,
    private val events: EventsManager
) : CallListener {

    /**
     * Calls declined because we couldn't take them; the user is still told about them as
     * missed calls.
     */
    private val declinedWhileInCall = mutableSetOf<String>()

    override fun incomingCallReceived(call: Call) {
        log("incomingCallReceived: ${call.identifier}")

        if (calls.isInCall) {
            log("Declining incoming call (${call.identifier}) as we are in a call already")
            declineAsBusy(call)
            return
        }

        log("Setting up incoming call (${call.identifier}")

        calls.add(call)

        events.broadcast(IncomingCallReceived::class)
    }

    /**
     * Decline an incoming call we can't take, which the user is then told about as a missed call.
     */
    @SuppressLint("MissingPermission")
    internal fun declineAsBusy(call: Call) {
        declinedWhileInCall.add(call.identifier)
        pil.voipLib.actions(call).decline(Reason.Busy)
    }

    override fun outgoingCallCreated(call: Call) {
        log("outgoingCallCreated: ${call.identifier}")

        calls.add(call)

        if (calls.isInTransfer) {
            events.broadcast(AttendedTransferStarted::class)
        } else {
            events.broadcast(OutgoingCallStarted::class)
        }
    }

    override fun callConnected(call: Call) {
        log("callConnected: ${call.identifier}")

        pil.androidCallFramework.connection?.setActive()

        events.broadcast(
            if (!calls.isInTransfer)
                CallConnected::class
            else
                AttendedTransferConnected::class
        )
    }

    override fun callEnded(call: Call) {
        log("callEnded: ${call.identifier}")

        if (!calls.callExists(call)) {
            log("Ignoring the end of a call we never set up (${call.identifier})")
            return
        }

        val currentSessionState = pil.sessionState
        val isInTransfer = calls.isInTransfer

        calls.removeCall(call)

        if (isInTransfer) {
            events.broadcast(AttendedTransferAborted(currentSessionState))
        } else {
            events.broadcast(CallEnded(currentSessionState))
        }
    }

    override fun attendedTransferMerged(call: Call) {
        log("attendedTransferMerged: ${call.identifier}")

        val currentSessionState = pil.sessionState

        calls.removeCall(call)

        events.broadcast(AttendedTransferEnded(currentSessionState))
    }

    override fun callReleased(call: Call) {
        pil.platformIntegrator.notifyIfMissedCall(
            call,
            declinedWhileInCall = declinedWhileInCall.remove(call.identifier),
        )
        pil.androidCallFramework.prune()
    }

    override fun streamsStarted() {
        log("Streams have started, properly routing audio.")
        pil.androidCallFramework.connection?.updateCurrentRouteBasedOnAudioState()
    }

    override fun availableAudioDevicesUpdated() {
        log("Available audio devices have been updated, sync with current selection.")
        pil.androidCallFramework.connection?.updateCurrentRouteBasedOnAudioState()
    }

    override fun currentAudioDeviceHasChanged(audioDevice: AudioDevice) {
        log("Audio device has been changed to [${audioDevice.deviceName}]")
    }

    override fun callUpdated(call: Call) = events.broadcast(CallStateUpdated::class)
}