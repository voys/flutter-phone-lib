//
//  VoipLibEventTranslator.swift
//  PIL
//
//  Created by Jeremy Norman on 04/03/2021.
//

import Foundation
import CallKit

class VoipLibEventTranslator: VoIPLibCallDelegate {
    
    private let pil: PIL

    /// Calls declined because we were already in one; the user is still told about them as missed calls.
    private var declinedWhileInCall = Set<Int>()
    
    init(pil: PIL) {
        self.pil = pil
    }
    
    // MARK: CallDelegate methods
    public func incomingCallReceived(_ incomingCall: VoIPLibCall) {
        pil.writeLog("VoipLib event incomingCallReceived: \(incomingCall.callId)")
        
        if (pil.calls.isInCall) {
            pil.writeLog("Declining incoming call: \(incomingCall.callId) as we are in a call already")
            if let hash = incomingCall.callHash {
                declinedWhileInCall.insert(hash)
            }
            _ = pil.voipLib.actions(call: incomingCall).declineAsBusy()
            return
        }

        if pil.iOSCallKit.takeDeclinedPushCall() {
            pil.writeLog("Declining incoming call: \(incomingCall.callId) as the user declined its push already")
            _ = pil.voipLib.actions(call: incomingCall).decline()
            return
        }

        pil.writeLog("Setting up the incoming call")
        
        pil.calls.add(voipLibCall: incomingCall)
        
        pil.events.broadcast(event: .incomingCallReceived(state: pil.sessionState))
    }

    public func outgoingCallCreated(_ call: VoIPLibCall) {
        pil.writeLog("VoipLib event outgoingCallCreated: \(call.callId)")
        
        pil.calls.add(voipLibCall: call)
        
        if (pil.calls.isInTransfer) {
            pil.events.broadcast(event: .attendedTransferStarted(state: pil.sessionState))
            return
        }
        
        pil.writeLog("Setting up the outgoing call")
        pil.events.broadcast(event: .outgoingCallStarted(state: pil.sessionState))
    }

    public func callUpdated(_ call: VoIPLibCall, message: String) {
        pil.writeLog("VoipLib event callUpdated")
        pil.events.broadcast(event: .callStateUpdated(state: pil.sessionState))
    }

    public func callConnected(_ call: VoIPLibCall) {
        pil.writeLog("VoipLib event callConnected")
        
        if pil.calls.isInTransfer {
            pil.events.broadcast(event: .attendedTransferConnected(state: pil.sessionState))
            return
        }
        
        pil.events.broadcast(event: .callConnected(state: pil.sessionState))
    }

    public func callEnded(_ call: VoIPLibCall) {
        pil.writeLog("VoipLib event callEnded")

        if !pil.calls.contains(voipLibCall: call) {
            pil.writeLog("Ignoring the end of a call we never set up: \(call.callId)")
            return
        }
        
        let currentSessionState = pil.sessionState
        let isInTransfer = pil.calls.isInTransfer
        
        pil.calls.remove(voipLibCall: call)
        
        if isInTransfer {
            pil.writeLog("Call ended in transfer")
            pil.events.broadcast(event: .attendedTransferAborted(state: currentSessionState))
        } else {
            pil.events.broadcast(event: .callEnded(state: currentSessionState))
        }
    }
    
    func attendedTransferMerged(_ call: VoIPLibCall) {
        pil.writeLog("VoipLib event attendedTransferMerged")
        
        pil.calls.remove(voipLibCall: call)
        
        pil.events.broadcast(event: .attendedTransferEnded(state: pil.sessionState))
    }
    
    public func callReleased(_ call: VoIPLibCall) {
        let wasDeclinedWhileInCall = call.callHash.map { declinedWhileInCall.remove($0) != nil } ?? false
        pil.platformIntegrator.notifyIfMissedCall(call: call, declinedWhileInCall: wasDeclinedWhileInCall)
    }
}
