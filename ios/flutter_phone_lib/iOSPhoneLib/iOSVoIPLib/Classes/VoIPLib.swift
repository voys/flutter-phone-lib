//
//  SpindleSIPFramework.swift
//  Pods-SpindleSIPFramework_Example
//
//  Created by Fabian Giger on 14/04/2020.
//

import Foundation
import linphonesw
import Swinject

class VoIPLib {
    
    static public let shared = VoIPLib()
    
    var isInitialized: Bool {
        get { linphone.isInitialized }
    }

    var version: String {
        Core.getVersion
    }
    
    var config: VoIPLibConfig? {
        linphone.config
    }
    
    var isRegistered: Bool {
        linphone.linphoneCore?.defaultAccount?.state == .Ok
    }

    var audio: LinphoneAudio {
        linphone.linphoneAudio
    }
    
    let linphone: LinphoneManager
    
    init() {
        linphone = LinphoneManager()
    }
    
    func initialize(config: VoIPLibConfig) {
        if (!isInitialized) {
            _ = linphone.initialize(config: config)
        }
    }
    
    /// This `registers` your user on SIP. You need this before placing a call.
    /// - Returns: Bool containing register result
    func register(callback: @escaping RegistrationCallback) {
        linphone.register(callback: callback)
    }
    
    func refreshRegistration() {
        linphone.refreshRegistration()
    }
    
    func terminateAllCalls() {
        linphone.terminateAllCalls()
    }
    
    /// This `unregisters` your user on SIP.
    ///
    /// - Parameters:
    ///     - finished: Called async when unregistering is done.
    func unregister() {
        linphone.unregister()
    }

    /// Unregisters and calls `completion` once the server has answered or it has timed out.
    func unregisterAndWait(completion: @escaping () -> Void) {
        linphone.unregisterAndWait(completion: completion)
    }
    
    /// Configure the audio session for a call with Linphone's settings.
    /// Linphone requires this in the `CXProviderDelegate` callbacks that start an outgoing call
    /// or answer an incoming call, so the session is set up before CallKit activates it.
    func configureAudioSession() {
        linphone.configureAudioSession()
    }

    /// Tell Linphone that CallKit activated or deactivated the audio session.
    /// Must be called from the `CXProviderDelegate`'s `didActivate` and `didDeactivate`, whether or not
    /// a call still exists: by the time CallKit deactivates the session the call has usually ended.
    ///
    /// - Parameters:
    ///     - enabled: Whether the audio session is active
    func setAudio(enabled: Bool) {
        linphone.setAudio(enabled: enabled)
    }

    /// Call a phone number
    ///
    /// - Parameters:
    ///     - number: The phone number to call
    /// - Returns: Returns true when call succeeds, false when the number is an empty string or the phone service isn't ready.
    func call(to number: String) -> Bool {
        return linphone.call(to: number) != nil
    }
    
    var isMicrophoneMuted:Bool {
        get {
            linphone.isMicrophoneMuted
        }
        
        set(muted) {
            linphone.setMicrophone(muted: muted)
        }
    }
    
    func actions(call: VoIPLibCall) -> Actions {
        Actions(linphoneManager: linphone, call: call)
    }
    
    func startEchoCancellerCalibration() {
        do {
            try linphone.linphoneCore?.startEchoCancellerCalibration()
        } catch {}
    }
}
