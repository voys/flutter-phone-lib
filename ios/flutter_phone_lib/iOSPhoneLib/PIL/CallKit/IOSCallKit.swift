//
//  CallKitDelegate.swift
//  PIL
//
//  Created by Chris Kontos on 22/12/2020.
//

import Foundation
import CallKit
import UserNotifications
import AVKit

class IOSCallKit: NSObject {

    private var timer: Timer?
    public var provider: CXProvider
    public let controller = CXCallController()
    private let notifications = NotificationCenter.default
    private let pil: PIL
    private let voipLib: VoIPLib

    /// The observer also lists other apps' calls, such as cellular ones, which aren't ours to find or end.
    private var ownCallUuids = Set<UUID>()
    private var ownCalls: [CXCall] { controller.callObserver.calls.filter { ownCallUuids.contains($0.uuid) } }

    /// When the user declined a push-reported call whose INVITE hadn't arrived yet.
    private var declinedPushCallAt: Date?

    init(pil: PIL, voipLib: VoIPLib) {
        self.pil = pil
        self.voipLib = voipLib
        self.provider = CXProvider(configuration: IOSCallKit.self.createConfiguration())
        super.init()
    }
    
    public func initialize() {
        refresh()
        self.provider.setDelegate(self, queue: nil)
        self.controller.callObserver.setDelegate(self, queue: .main)
    }

    func refresh() {
        self.provider.configuration = IOSCallKit.self.createConfiguration()
    }

    private static func createConfiguration() -> CXProviderConfiguration {
        let providerConfiguration = CXProviderConfiguration(
                localizedName: Bundle.main.infoDictionary![kCFBundleNameKey as String] as! String
        )

        if let icon = UIImage(named: "PhoneIntegrationLibCallKitIcon") {
            providerConfiguration.iconTemplateImageData = icon.pngData()
        }
        
        providerConfiguration.maximumCallGroups = 1
        providerConfiguration.maximumCallsPerCallGroup = 1
        providerConfiguration.supportsVideo = false
        providerConfiguration.supportedHandleTypes = [CXHandle.HandleType.phoneNumber]
        providerConfiguration.includesCallsInRecents = false
        
        if let pil = PIL.shared {
            providerConfiguration.includesCallsInRecents = pil.preferences.includesCallsInRecents
            
            if pil.preferences.useApplicationRingtone {
                providerConfiguration.ringtoneSound = pil.app.ringtonePath
            }
        }
        
        return providerConfiguration
    }

    func reportIncomingCall(phoneNumber: String, callerName: String) {
        self.pil.writeLog("Reporting incoming call!")
        declinedPushCallAt = nil

        let update = CXCallUpdate()

        update.remoteHandle = CXHandle(
                type: CXHandle.HandleType.phoneNumber,
                value: phoneNumber
        )
        
        update.localizedCallerName = "\(callerName) (\(phoneNumber))"

        reportNewIncomingCall(update: update)
    
        performSanityCheck()
    }
    
    /// An INVITE can arrive without a push having reported it, e.g. once CallKit has given up on a late one.
    func reportIncomingCallIfUnknown(call: Call) {
        if hasActiveCalls { return }

        pil.writeLog("Reporting an incoming call CallKit doesn't know about yet")

        reportNewIncomingCall(update: createUpdate(call: call))
    }

    /// Whether this INVITE belongs to a push call the user already declined, so it mustn't ring again.
    func takeDeclinedPushCall() -> Bool {
        guard let declinedAt = declinedPushCallAt, !hasActiveCalls else { return false }

        declinedPushCallAt = nil
        return Date().timeIntervalSince(declinedAt) < 30
    }

    private func reportNewIncomingCall(update: CXCallUpdate) {
        let uuid = UUID()
        ownCallUuids.insert(uuid)

        provider.reportNewIncomingCall(with: uuid, update: update) { error in
            if let error = error {
                self.ownCallUuids.remove(uuid)
                self.pil.writeLog("ERROR: \(error.localizedDescription)")
            }
        }
    }

    private func performSanityCheck() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            if self.hasActiveCalls {
                self.pil.writeLog("Performing sanity check that we have an active library while there are calls ringing")
                
                if !self.pil.voipLib.isInitialized {
                    self.pil.writeLog("VoIP library is not booted, ending all calls")
                    self.endAllCalls(reason: .failed)
                    return
                }
                   
                if !self.pil.calls.isInCall {
                    self.pil.writeLog("VoIP library appears to have been booted however there does not appear to be an active call, ending all CallKit calls.")
                    self.endAllCalls(reason: .failed)
                }
            }
        }
    }
    
    func cancelIncomingCall(reason: CXCallEndedReason = CXCallEndedReason.failed, date: Date = Date()) {
        if !hasActiveCalls {
            pil.writeLog("cancelIncomingCall was requested but there are no active CallKit calls.")
            return
        }
        
        guard let call = ownCalls.last(where: { !$0.hasConnected && !$0.isOutgoing }) else {
            pil.writeLog("Unable to find ringing call to cancel in CallKit")
            return
        }

        pil.writeLog("Cancelling incoming call with uuid \(call.uuid), the user will have been alerted for the incoming call already")
        provider.reportCall(with: call.uuid, endedAt: nil, reason: reason)
    }
    
    func endAllCalls(reason: CXCallEndedReason = CXCallEndedReason.remoteEnded, date: Date? = nil) {
        ownCalls.forEach { call in
            pil.writeLog("Ending call with UUID: \(call.uuid), reason: \(reason.rawValue)")
            provider.reportCall(with: call.uuid, endedAt: date, reason: reason)
        }
    }
    
    func startCall(number: String) {
        if hasActiveCalls {
            pil.writeLog("Unable to start new call while CallKit has at least 1 active call")
            return
        }
        
        let handle = CXHandle(type: .phoneNumber, value: number)
        let uuid = UUID()
        let action = CXStartCallAction(call: uuid, handle: handle)
        action.isVideo = false
        ownCallUuids.insert(uuid)
        
        controller.requestTransaction(with: action) { error in
            if let error = error {
                self.ownCallUuids.remove(uuid)
                self.pil.writeLog("Failed to start call: \(error.localizedDescription)")
                self.pil.events.broadcast(event: .outgoingCallSetupFailed(reason: .rejectedByCallKit))
            }
        }
    }
    
    func reportOutgoingCallConnecting() {
        if let uuid = findCallUuid() {
            provider.reportOutgoingCall(with:uuid, connectedAt: Date())
        }
    }
    
    func updateCall(call: Call) {
        if let uuid = findCallUuid() {
            pil.iOSCallKit.provider.reportCall(with: uuid, updated: createUpdate(call: call))
        }
    }

    private func createUpdate(call: Call) -> CXCallUpdate {
        let update = CXCallUpdate()
        update.hasVideo = false
        update.localizedCallerName = call.prettyRemotePartyHeading
        update.remoteHandle = CXHandle(
                type: CXHandle.HandleType.phoneNumber,
                value: call.remoteNumber
        )
        update.supportsGrouping = false
        update.supportsUngrouping = false
        update.supportsHolding = true
        update.supportsDTMF = true
        return update
    }
    
    public func findCallUuid() -> UUID? {
        ownCalls.first?.uuid
    }

    private var hasActiveCalls: Bool {
        get {
            !ownCalls.isEmpty
        }
    }
}

extension IOSCallKit: CXProviderDelegate {
    
    func providerDidReset(_ provider: CXProvider) {
        ownCallUuids.removeAll()
        voipLib.terminateAllCalls()
    }

    public func provider(_ provider: CXProvider, perform action: CXAnswerCallAction) {
        callExists(action) { call in
            voipLib.configureAudioSession()
            voipLib.actions(call: call).accept()
            action.fulfill()
        }
    }

    public func provider(_ provider: CXProvider, perform action: CXEndCallAction) {
        if pil.calls.list.callArray.isEmpty {
            let call = controller.callObserver.calls.first { $0.uuid == action.callUUID }
            if let call = call, !call.isOutgoing, !call.hasConnected {
                pil.writeLog("Push call declined before its INVITE arrived")
                declinedPushCallAt = Date()
            }
            action.fulfill()
            return
        }

        pil.calls.list.callArray.forEach { call in
            voipLib.actions(call: call).end()
            action.fulfill()
        }
    }

    public func provider(_ provider: CXProvider, perform action: CXStartCallAction) {
        if let number = action.handle.value as? String {
            voipLib.configureAudioSession()

            if !self.voipLib.call(to: number) {
                self.pil.events.broadcast(event: .outgoingCallSetupFailed(reason: .unknown))
                // Failing it ends the call in CallKit, which would otherwise stay up with nothing behind it.
                action.fail()
                return
            }
            action.fulfill()
        }
    }

    public func provider(_ provider: CXProvider, perform action: CXSetMutedCallAction) {
        voipLib.isMicrophoneMuted = action.isMuted
        action.fulfill()
    }
    
    public func provider(_ provider: CXProvider, perform action: CXSetHeldCallAction) {
        callExists(action) { call in
            voipLib.actions(call: call).hold(onHold: action.isOnHold)
            action.fulfill()
        }
    }

    public func provider(_ provider: CXProvider, perform action: CXPlayDTMFCallAction) {
        callExists(action) { call in
            voipLib.actions(call: call).sendDtmf(dtmf: action.digits)
            action.fulfill()
        }
    }

    public func provider(_ provider: CXProvider, didActivate audioSession: AVAudioSession) {
        pil.writeLog("CallKit activated the audio session: \(audioSession.stateForLog)")

        voipLib.setAudio(enabled: true)

        // Activated again after an interruption, which would otherwise leave the old timer running too.
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true, block: { timer in
            if self.pil.calls.activeCall == nil {
                timer.invalidate()
            }
            
            self.pil.events.broadcast(event: .callDurationUpdated(state: self.pil.sessionState))
        })
    }

    public func provider(_ provider: CXProvider, didDeactivate audioSession: AVAudioSession) {
        pil.writeLog("CallKit deactivated the audio session")

        // Not tied to a call: the call has usually been removed by the time CallKit deactivates the
        // session, and Linphone must still be told, or it treats the session as active on the next call.
        voipLib.setAudio(enabled: false)
    }
}

extension IOSCallKit: CXCallObserverDelegate {
    func callObserver(_ callObserver: CXCallObserver, callChanged call: CXCall) {
        if call.hasEnded {
            ownCallUuids.remove(call.uuid)
        }

        let callCount = ownCalls.count
        
        if callCount >= 2 && pil.calls.isInCall {
            pil.writeLog("We have detected another call in CallKit while we are already in a Vialer call, remove it from CallKit")
            cancelIncomingCall()
        }
        
        pil.writeLog("CXCallObserverDelegate has detected call change, currently has \(callCount) calls")
    }
}

extension IOSCallKit {

    private func callExists(_ action: CXCallAction? = nil, callback: (VoIPLibCall) -> Void) {
        if pil.calls.isInTransfer {
            if let call = pil.calls.activeVoipLibCall {
                pil.writeLog("CXCallAction \(action.debugDescription) completed on transfer target")
                callback(call)
                action?.fulfill()
            }
            return
        }
        
        if let call = pil.calls.activeVoipLibCall {
            pil.writeLog("CXCallAction \(action.debugDescription) completed on active call")
            callback(call)
            action?.fulfill()
            return
        }
        
        pil.writeLog("CXCallAction \(action.debugDescription) has failed")
        action?.fail()
    }
}

