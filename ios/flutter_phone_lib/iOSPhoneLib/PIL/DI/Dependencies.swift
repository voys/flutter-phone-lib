//
//  Dependencies.swift
//  PIL
//
//  Created by Jeremy Norman on 15/02/2021.
//

import Foundation
import CallKit
import AVFoundation
import UserNotifications

let di = Dependencies()

/// Every service is created once, on first use.
///
/// Wired by hand because every dependency is a singleton, which doesn't need a DI framework.
/// If the library grows to need scopes or test overrides, a package such as Factory is worth it.
final class Dependencies {

    // Only read once a service needs it, by which time PIL's initializer has set it.
    lazy var pil: PIL = PIL.shared!

    var voipLib: VoIPLib { VoIPLib.shared }

    lazy var callActions = CallActions(
        controller: CXCallController(),
        pil: pil,
        voipLib: voipLib,
        systemTones: systemTones
    )

    lazy var events = EventsManager(pil: pil, calls: calls)

    lazy var calls = Calls(factory: callFactory)

    lazy var audio = AudioManager(
        pil: pil,
        voipLib: voipLib,
        audioSession: AVAudioSession.sharedInstance(),
        callActions: callActions
    )

    lazy var contacts = Contacts()

    lazy var callFactory = PILCallFactory(contacts: contacts)

    lazy var voipLibEventTranslator = VoipLibEventTranslator(pil: pil)

    lazy var platformIntegrator = PlatformIntegrator(
        pil: pil,
        missedCallNotification: missedCallNotification,
        callFactory: callFactory
    )

    lazy var iOS = IOS(pil: pil)

    lazy var voipLibHelper = VoIPLibHelper(voipLib: voipLib, pil: pil)

    lazy var iOSCallKit = IOSCallKit(pil: pil, voipLib: voipLib)

    lazy var missedCallNotification = MissedCallNotification(
        center: UNUserNotificationCenter.current()
    )

    lazy var systemTones = SystemTones()
}
