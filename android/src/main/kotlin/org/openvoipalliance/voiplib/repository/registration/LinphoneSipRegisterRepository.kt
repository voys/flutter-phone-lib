package org.openvoipalliance.voiplib.repository.registration

import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import org.linphone.core.*
import org.openvoipalliance.androidphoneintegration.PIL
import org.openvoipalliance.androidphoneintegration.configuration.Auth
import org.openvoipalliance.androidphoneintegration.logWithContext
import org.openvoipalliance.androidphoneintegration.logging.LogLevel
import org.openvoipalliance.androidphoneintegration.logging.LogLevel.ERROR
import org.openvoipalliance.androidphoneintegration.logging.LogLevel.INFO
import org.openvoipalliance.voiplib.RegistrationCallback
import org.openvoipalliance.voiplib.model.RegistrationState.FAILED
import org.openvoipalliance.voiplib.model.RegistrationState.REGISTERED
import org.openvoipalliance.voiplib.model.RegistrationState as RegistrationOutcome
import org.openvoipalliance.voiplib.repository.LinphoneCoreInstanceManager
import org.openvoipalliance.voiplib.repository.SimpleCoreListener

internal class LinphoneSipRegisterRepository(
    private val pil: PIL,
    private val linphoneCoreInstanceManager: LinphoneCoreInstanceManager,
) {
    private val registrationListener = RegistrationListener()

    private val callbacks = mutableListOf<RegistrationCallback>()

    /**
     * We're going to store the auth object that we used to authenticate with successfully, so we
     * know we need to re-register if it has changed.
     */
    private var lastRegisteredCredentials: Auth? = null

    private var unregisteringAccount: Account? = null

    private var unregisterCompletion: (() -> Unit)? = null

    private val mainHandler = Handler(Looper.getMainLooper())

    private val unregisterTimeout = Runnable { finishUnregister("timed out", ERROR) }

    @Throws(CoreException::class)
    fun register(callback: RegistrationCallback) {
        val core = linphoneCoreInstanceManager.safeLinphoneCore ?: run {
            log("Unable to register, no linphone core", ERROR)
            callback(FAILED)
            return
        }
        core.healNetworkConnections()

        val auth = pil.auth ?: run {
            log("Unable to register with no auth", ERROR)
            callback(FAILED)
            return
        }

        if (lastRegisteredCredentials != pil.auth && lastRegisteredCredentials != null) {
            log("Auth appears to have changed, unregistering old.")
            unregister()
        }

        core.apply {
            removeListener(registrationListener)
            addListener(registrationListener)
        }

        callbacks += callback

        if (core.accountList.isNotEmpty()) {
            log("We are already registered, refreshing our registration")
            core.refreshRegisters()
            core.iterate()
            log("Registration refreshed")
            return
        }

        log("No SIP account found, registering for the first time.")

        if (auth.port < 1 || auth.port > 65535) {
            throw IllegalArgumentException("Unable to register with a server when port is invalid: ${auth.port}")
        }

        val account = createAccount(core, auth.username, auth.domain, auth.port.toString())

        if (core.addAccount(account) == -1) {
            callbacks.remove(callback)
            callback(FAILED)
            return
        }

        core.apply {
            addAuthInfo(createAuthInfo(auth))
            defaultAccount = account
        }

        lastRegisteredCredentials = auth
    }

    private fun createAuthInfo(auth: Auth) =
        Factory.instance().createAuthInfo(
            auth.username,
            auth.username,
            auth.password,
            null,
            null,
            auth.domain
        )

    private fun createAccount(
        core: Core,
        name: String,
        domain: String,
        port: String,
    ): Account = core.createAccount(
        core.createAccountParams().apply {
            identityAddress = core.interpretUrl("sip:$name@$domain:$port", false)
            isRegisterEnabled = true
            // [transport=tls] must be included or you will experience intermittent certification
            // verification issues - especially when changing networks.
            serverAddress = core.interpretUrl("sip:$domain;transport=tls", false)
            transport = TransportType.Tls
        }
    )

    fun unregister() = linphoneCoreInstanceManager.safeLinphoneCore?.apply {
        clearAccounts()
        clearAllAuthInfo()
    }.also {
        log("Unregister complete")
    }

    fun unregisterAndWait(onComplete: () -> Unit) {
        unregisterCompletion?.let { previous ->
            unregisterCompletion = { previous(); onComplete() }
            return
        }

        val core = linphoneCoreInstanceManager.safeLinphoneCore
        val account = core?.defaultAccount

        if (core == null || account == null) {
            log("Nothing to unregister.")
            onComplete()
            return
        }

        unregisteringAccount = account
        unregisterCompletion = onComplete
        mainHandler.postDelayed(unregisterTimeout, UNREGISTER_TIMEOUT_MS)

        log("Unregistering account.")
        account.params = account.params.clone().apply { isRegisterEnabled = false }
    }

    private fun finishUnregister(outcome: String, level: LogLevel = INFO) {
        val onComplete = unregisterCompletion ?: return
        unregisterCompletion = null
        unregisteringAccount = null
        mainHandler.removeCallbacks(unregisterTimeout)

        log("Unregister $outcome", level)
        onComplete()
    }

    private inner class RegistrationListener : SimpleCoreListener {

        /**
         * It is sometimes possible that a failed registration will occur before a successful one
         * so we will track the time of the first registration update before determining it has
         * failed.
         */
        private var startTime: Long? = null

        private val currentTime: Long
            get() = SystemClock.elapsedRealtime()

        private var followUp: Runnable? = null

        override fun onAccountRegistrationStateChanged(
            core: Core,
            account: Account,
            state: RegistrationState?,
            message: String,
        ) {
            log("State change: ${state?.name} - $message")

            if (account == unregisteringAccount) {
                when (state) {
                    RegistrationState.Cleared -> finishUnregister("cleared")
                    RegistrationState.Failed -> finishUnregister("failed: $message", ERROR)
                    else -> {}
                }
                return
            }

            if (callbacks.isEmpty()) {
                log("Callback not set so registration state change has not done anything.")
                reset()
                return
            }

            // If the registration was successful, just immediately invoke the callback and reset
            // all timers.
            if (state == RegistrationState.Ok) {
                log("Successful, resetting timers.")
                reset()
                finish(REGISTERED)
                return
            }

            // If there is no start time, we want to set it to begin the timer.
            val startTime = this.startTime ?: run {
                val startTime = currentTime
                this.startTime = startTime
                log("Started registration timer: $startTime.")
                startTime
            }

            if (hasExceededTimeout(startTime)) {
                unregister()
                log("Registration timeout has been exceeded, registration failed.", ERROR)
                reset()
                finish(FAILED)
                return
            }

            // Queuing call of this method so we ensure that the callback is eventually invoked
            // even if there are no future registration updates.
            cancelFollowUp()
            followUp = Runnable {
                onAccountRegistrationStateChanged(
                    core,
                    account,
                    state,
                    "Automatically called to ensure callback is executed"
                )
            }.also { mainHandler.postDelayed(it, CLEAN_UP_DELAY) }
        }

        override fun onCallReceiveMasterKeyChanged(core: Core, call: Call, masterKey: String?) {
            log("onCallReceiveMasterKeyChanged: Not implemented")
        }

        override fun onCallSendMasterKeyChanged(core: Core, call: Call, masterKey: String?) {
            log("onCallSendMasterKeyChanged: Not implemented")
        }

        override fun onChatRoomSessionStateChanged(
            core: Core,
            chatRoom: ChatRoom,
            state: Call.State?,
            message: String
        ) {
            log("onChatRoomSessionStateChanged: Not implemented")
        }

        override fun onSubscribeReceived(
            core: Core,
            linphoneEvent: Event,
            subscribeEvent: String,
            body: Content?
        ) {
            log("onSubscribeReceived: Not implemented")
        }

        override fun onRemainingNumberOfFileTransferChanged(
            core: Core,
            downloadCount: Int,
            uploadCount: Int
        ) {
            log("onRemainingNumberOfFileTransferChanged: Not implemented")
        }

        override fun onReferReceived(
            core: Core,
            referToAddr: Address,
            customHeaders: Headers,
            content: Content?
        ) {
            log("onReferReceived: Not implemented")
        }

        override fun onMessageWaitingIndicationChanged(
            core: Core,
            lev: Event,
            mwi: MessageWaitingIndication
        ) {
            log("onMessageWaitingIndicationChanged: Not implemented")
        }

        override fun onSnapshotTaken(core: Core, filePath: String) {
            log("onSnapshotTaken: Not implemented")
        }

        override fun onPreviewDisplayErrorOccurred(core: Core, errorCode: Int) {
            log("onPreviewDisplayErrorOccurred: Not implemented")
        }

        private fun hasExceededTimeout(startTime: Long): Boolean =
            (startTime + REGISTRATION_TIMEOUT_MS) < currentTime

        private fun reset() {
            startTime = null
            cancelFollowUp()
        }

        private fun cancelFollowUp() {
            followUp?.let { mainHandler.removeCallbacks(it) }
            followUp = null
        }
    }

    private fun finish(state: RegistrationOutcome) {
        val pending = callbacks.toList()
        callbacks.clear()
        pending.forEach { it(state) }
    }

    private fun log(message: String, level: LogLevel = INFO) =
        logWithContext(message, "SIP-REGISTER", level)

    companion object {
        /**
         * The amount of time to wait before determining registration has failed.
         */
        const val REGISTRATION_TIMEOUT_MS = 5000L

        /**
         * The time that we will wait before executing the method again to clean-up.
         */
        const val CLEAN_UP_DELAY = 1000L

        /**
         * The amount of time to wait for the server to answer an un-REGISTER, e.g. when there is
         * no network.
         */
        const val UNREGISTER_TIMEOUT_MS = 5000L
    }
}

/**
 * Makes sure the connection to the SIP server still works before registering, reconnecting if it
 * doesn't, for example after the device has been dozing. Linphone only does this when processing a
 * push, and without a Call-ID it does it without waiting for a call.
 */
private fun Core.healNetworkConnections() = processPushNotification("")
