# Changelog

## [1.0.22] - 2026-12-18

- `Call` now has `audioStats`, which is null until the audio stream has started. It has the incoming loss and late rates (what the user hears), the outgoing loss rate as reported by the other side (what the other party hears), and the round trip delay. Apps can use it to warn about a bad connection only when the user's own audio suffers, instead of on the MOS, which also drops for problems the user can't hear.
- `Call` now has `incomingConnectionQuality`, `outgoingConnectionQuality` and `connectionQuality`, which judge `audioStats` as a `ConnectionQuality`: `excellent`, `good`, `fair` or `poor`, or `unknown` before the audio stream has started. Incoming is how well the user hears the other party, outgoing how well the other party hears the user, and `connectionQuality` is the worse of the two. Each is based on lost and late packets in that direction and on the round trip delay.

## [1.0.21] - 2026-12-16

- On Android, the call's audio now only moves between the earpiece and the speaker when the app asks for it. Before, it also followed when Android switched between them on its own, and each switch cut out the audio for a moment. This may be why some users lose audio when a notification arrives. Changes to and from Bluetooth and wired headsets are still followed.
- On iOS, the library now tells PushKit when it has finished handling an incoming call push, once the middleware has been answered or the push turned out not to be a VoIP push. Before, it never did, so iOS had no clean point to suspend the app after a push.
- On iOS, the library no longer depends on Swinject. Apps that commit their own `Package.resolved` can resolve their Swift packages again to drop it.

## [1.0.20] - 2026-12-15

- On Android, switching to the speaker no longer changes the call volume. Before, the library moved it up one step a second after every switch, or down one step at its maximum, so the speaker volume kept shifting as the user switched back and forth. Linphone already corrects the volume after a route change.
- On Android, switching the audio route now stays on the audio driver (AAudio or OpenSL ES) that Linphone is already using, when that driver has a matching device. Before, a switch could pick a device on the other driver, which made Linphone reopen the sound card and could cut out the audio.

## [1.0.19] - 2026-12-09

- On iOS, the library now uses Linphone's audio-only SDK (`linphone-sdk-swift-ios` 5.5.46-novideo). Apps no longer need `NSCameraUsageDescription` in their Info.plist to pass App Store review: before, App Store Connect rejected uploads without it (ITMS-90683) because the SDK contained camera code. Apps that commit their own `Package.resolved` must resolve their Swift packages again to pick it up.
- The echo limiter is no longer used on the speaker. Before, it turned the microphone down while the other side was talking, so the user was cut off when both talked at once, and it replaced echo cancellation, which now stays on for every audio route.

## [1.0.18] - 2026-12-08

- An incoming call that arrives while the user is already in a call is now declined as busy, and the user gets a missed call notification for it. Before, it was ignored, so the caller kept hearing it ring.
- `sendDtmf` now sends every digit it is given. Before, Android only sent the first one, and on iOS digits typed quickly one after another could be dropped.
- An attended transfer is now only reported as merged once it has connected. Before, it was reported as soon as it started, even when it then failed.
- A call that ends after `stop` is still cleaned up. Before, its events were dropped, so the app and the system call UI could keep showing it.
- `PhoneLib.close` now allows a new `initializePhoneLib` even when stopping the native side fails.
- On Android, the phone now vibrates for an incoming call when it is on vibrate, or when "vibrate when ringing" is on, and no ringtone plays when the user has chosen "None". Before, it never vibrated. The library now requests the `VIBRATE` permission.
- On Android, an incoming call that the Android Telecom framework refuses is now declined. Before, it was left ringing for the caller.
- Fixed a bug on Android where an incoming call push could not be matched to its call.
- On Android, an incoming call push that arrives without a network connection now waits for the network before registering, as it was meant to. Before, it registered right away and failed. When it gives up waiting, the middleware is now told `NO_CONNECTIVITY`; before, it got no reason.
- On Android, an outgoing call that fails to start now sends `OutgoingCallSetupFailed` with the reason `UNKNOWN` and is ended in the system call UI.
- On Android, Bluetooth audio now goes to the device Android chose when several are connected, and the echo settings for the speaker are now also applied when the system changes the audio route.
- On Android, the audio route is now set again after a call is resumed from hold.
- On Android, release builds that are minified with R8 no longer break events and the stored settings. The library now has its own keep rules.
- On Android, `Contact.imageUri` is now `null` for a contact without a photo. Before, it was the URI `null`.
- On Android, `stop` keeps the user agent, so the phone lib can still start natively after `stop` and `start`.
- On Android, other apps can no longer send broadcasts to the library's notification button receiver or push service, and Linphone only listens on a random TLS port instead of also opening UDP and TCP ports.
- Fixed a bug on Android where a second Flutter engine, such as one used for background messages, could take away the app's method channel when it was closed, so events no longer reached Dart.
- On iOS, CallKit now only acts on the app's own calls. Before, a cellular call could be ended or treated as the app's call.
- On iOS, declining a call from its push before the call itself arrives no longer makes it ring again. A call that arrives without its push being reported to CallKit is now reported.
- On iOS, an outgoing call that fails to start is now ended in CallKit. Before, it stayed in the call UI.
- On iOS, `start` and `updatePreferences` now store the preferences, so a call that launches the app uses the latest ones.
- On iOS, the ringback tone shipped with the package is used when the app has none of its own.
- Fixed crashes on iOS when events or audio route changes arrived off the main thread, when toggling hold without a call, when Linphone failed to start, and when no middleware was set. On Android, fixed crashes when playing a DTMF tone locally and when stopping the ringer.

## [1.0.17] - 2026-12-03

- Linphone's audio is now only switched on and off when CallKit activates or deactivates the audio session, and it is always told when the session is deactivated. Before, the audio was switched on twice per call, and after a call Linphone still treated the session as active, so the next call started its audio at the wrong sample rate and restarted it.
- On iOS, the audio session is now set up for a voice call before CallKit activates it, as Linphone requires when starting or answering a call.
- Fixed a bug on iOS where the default audio route was always Bluetooth, even with no Bluetooth device connected.
- On iOS, the audio session's category, mode, sample rate and route are now logged when CallKit activates it and on every route change, to help diagnose audio problems.

## [1.0.16] - 2026-12-03

- Updated the Linphone SDK to 5.5.46 on Android (was 5.5.35) and iOS (was 5.4.24). It fixes registration not noticing a lost connection after registering, and security issues in RTP/RTCP, SIP and TLS handling. On iOS it also fixes an audio route bug when switching device during a call, and removes the iSAC and iLBC codecs.
- Fixed a bug on Android where the proximity sensor could turn the screen off during a call while the app was in the background, for example while the user was in another app.

## [1.0.15] - 2026-12-01

- Brings the changes from 1.0.12 and 1.0.13 into the same line as 1.0.14. They were released separately, so 1.0.14 did not have them: the SIP password is kept in secure storage, and on iOS `start` stores and `stop` removes the SIP account.

## [1.0.14] - 2026-11-26

- On iOS, `Call.callId` is now the call's SIP Call-ID, as Android already did. Before, it was always empty.

## [1.0.13] - 2026-11-23

- On iOS, `start` now stores the SIP account, as Android already did. Since 1.0.12 `stop` removes it, so an app that called `stop` and then `start` without `initializePhoneLib` was left without an account, and an incoming call could not start the phone lib until Flutter had run.

## [1.0.12] - 2026-11-23

- The SIP password is no longer kept in plain text. It was stored that way to be able to start natively, before Flutter runs, and is now kept in the iOS Keychain and with the Android Keystore through [shared_secure_storage](https://pub.dev/packages/shared_secure_storage). A password stored by an earlier version is moved the first time the app starts.
- On iOS, `stop()` now removes the stored SIP account, as Android already did. Before, the phone lib would still start natively with the previous account after the app had stopped it, for example on logout.

## [1.0.11] - 2026-11-20

- On iOS, `onCallEnded` now passes the call's end reason (e.g. `Busy Here`), as Android already did. Before, it was always empty.
- Fixed a bug on iOS where a call that started the app from a push always used the default ringtone, even when the app asked for its own.
- Fixed a bug on iOS where a contact without a given or family name (e.g. only a company) showed as a blank name. The caller's display name and number now show instead.
- Fixed a bug on iOS where the missed-call notification delegate never called its completion handler, which iOS requires.
- Fixed `Calls.active` throwing when the call has a contact.
- Fixed `RemoteMessage.fromMap` throwing when the message has no data.

## [1.0.10] - 2026-11-17

- Call states are now the same on Android and iOS. An incoming call that hasn't been answered is `RINGING` on both; Android reported it as `INITIALIZING`. An outgoing call is `INITIALIZING` until the other side rings, then `RINGING`; iOS reported it as `RINGING` straight away. Apps that check for `INITIALIZING` to detect an unanswered incoming call must check for `RINGING` instead. Use `Call.direction` to tell incoming and outgoing calls apart.
- On iOS a call is now `HELD_BY_LOCAL` as soon as hold starts, as it already was on Android. Before, iOS reported it as `CONNECTED` until the hold was confirmed.
- Fixed a bug on Android where ended calls were reported as `ERROR` instead of `ENDED`, and calls being updated or renegotiated as `ERROR` instead of `CONNECTED`.
- Added `PhoneLib.isRegistered`, which says whether the SIP account is currently registered.

## [1.0.9] - 2026-11-06

- Migrated the Android plugin to Flutter's built-in Kotlin. It no longer applies the Kotlin Gradle Plugin (KGP), so apps no longer get the warning that future Flutter versions will fail to build with it. Apps that keep `android.builtInKotlin=false` still build: Flutter applies KGP to the plugin, as long as the app declares KGP in its root `plugins {}` block.
- The Android plugin now compiles against SDK 36 (was 33). AGP 9 builds failed with SDK 33 because the androidx libraries that come with Flutter need SDK 34 or later. `minSdk` stays at 26.
- The example app uses AGP 9.1.0, Gradle 9.3.1 and built-in Kotlin, and its dependencies are upgraded.

## [1.0.8] - 2026-11-04

- Requires Flutter 3.47.0 or later (Dart 3.13 or later).
- Requires `equatable` 3. Apps still on `equatable` 2 must upgrade.
- `freezed` and `json_serializable` are now dev dependencies, so they are no longer pulled into apps that use this plugin.
- The example app uses the iOS UIScene lifecycle and the Gradle, AGP and Kotlin versions that Flutter 3.47 requires.
- Fixed a bug on Android where switching the audio route away from the speaker turned on software echo cancellation, even on devices with built-in echo cancellation. Both then ran at the same time, which can make the audio sound distorted or crackly.

## [1.0.7] - 2026-10-26

- The plugin no longer adds the `https://download.flutter.io` Maven repository to every project in the app's Android build. Builds failed when that host served a mismatched TLS certificate, and the Flutter Gradle plugin already provides the engine repository.

## [1.0.6] - 2026-10-24

- Resolve the iOS Linphone SDK package from the official GitHub mirror instead of gitlab.linphone.org

## [1.0.5] - 2026-10-23

- Upgraded the Android Linphone SDK from 5.4.94 to 5.5.35 to include upstream AAudio sound-card race and player lifecycle crash fixes.

## [1.0.4] - 2026-10-05

- Fixed a bug on iOS where the speaker button briefly showed as off after unholding a call that was on speaker. The audio state now keeps reporting the speaker while the call is on hold.

## [1.0.3] - 2026-09-30

- Added `PhoneLib.unregister()`, which removes the SIP registration from the server and completes once the server has confirmed it (or after about 5 seconds). `stop()` and `close()` don't wait for the server, so the registration could stay active until it expired. Call `unregister()` before them when logging out.

## [1.0.2] - 2026-09-30 [REVERTED]

- Reverted in 1.0.3. `stop()` and `close()` waited for the SIP unregister before clearing the credentials. They're back to the 1.0.1 behaviour, use `PhoneLib.unregister()` instead.

## [1.0.1] - 2026-09-03

- Supplementary contacts have been removed. The `SupplementaryContact` class is gone and `Preferences` no longer takes a `supplementaryContacts` argument.

## [1.0.0] - 2026-09-03

- The native libraries are now part of this plugin. Android Phone Integration Lib (0.1.147) and iOS Phone Lib (0.1.18) were vendored into the repository and are no longer external dependencies. Calling behaviour is unchanged.

## [0.0.46] - 2026-07-21

- Upgraded Android Phone Lib to 0.1.147 so ringtone isn't played briefly on the phone before switching to bluetooth

## [0.0.45] - 2026-03-27

- Upgraded Android Phone Lib to 0.1.146, you can now receive Vialer calls while on a GSM call

## [0.0.44] - 2025-12-16

- Fixed a bug on Android where background isolates (e.g. firebase_messaging) could interfere with the MethodChannel by setting it before the main app

## [0.0.42] - 2025-12-10

- Upgraded iOS Phone Lib to 0.1.18 to fix audio route reset issue when a call starts

## [0.0.41] - 2025-12-04

- Fixed an issue on iOS that transfer events weren't properly passed along

## [0.0.40] - 2025-11-17

- Added `playToneLocally()` method to play DTMF tones on-demand
- Added `playToneLocally` parameter to `sendDtmf()` for automatic local playback when sending DTMF

## [0.0.39] - 2025-10-27

- Fixed JVM target compatibility issue between Java and Kotlin compilation tasks on Android.

## [0.0.38] - 2025-10-27

- Solved dependency conflict with freezed 3.x in the project.

## [0.0.37] - 2025-07-29

- Migrated for iOS to Swift Package Manager 
- Upgraded APL to 0.1.142
- Upgraded IPL to 0.1.15

## [0.0.36] - 2025-03-18

- Android: Calls will now be rejected if you are in GSM or other-app call

## [0.0.35] - 2025-02-25

- Android: Calls will now be rejected if you are in GSM or other-app call

## [0.0.32] - 2024-10-25

- Android: It is now possible to enable advanced logging for voip

## [0.0.31] - 2024-10-25

- Updated iOSPhoneLib to 0.1.14 to optimise contact searching

## [0.0.30] - 2024-10-07

- Forcing ipv4

## [0.0.29] - 2024-10-04

- Upgraded APL to 0.1.138 to fix a bug where calls were ending early

## [0.0.28] - 2024-10-01

- Upgraded APL to 0.1.136 for improved incoming call handling

## [0.0.27] - 2024-09-27

- Upgraded APL to 0.1.135 for improved incoming call handling

## [0.0.26] - 2024-09-13

- Upgraded APL to 0.1.134 for improved incoming call handling
## [0.0.25] - 2024-09-06

- Fixed background push notifications not working on iOS

## [0.0.24] - 2024-09-05

- Microphone fix

## [0.0.23] - 2024-09-04

- Reverted change to re-add microphone as foreground service to fix audio disappearing when phone goes to background during a call

## [0.0.22] - 2024-08-27

- Improved experience when answering calls on iOS

## [0.0.21] - 2024-08-22

- Upgraded APL for foreground service requirements

## [0.0.19] - 2024-06-21

- Upgraded IPL to 0.1.11 for app icon badge support

## [0.0.18] - 2024-06-20

- Upgraded IPL to 0.1.10

## [0.0.15] - 2024-05-30

- Upgraded APL to 0.1.129

## [0.0.14] - 2024-02-27

- iOS: Supplementary contacts will be used for incoming calls

## [0.0.13] - 2024-02-26

- Android: Fixed a bug where media playback would not resume after an incoming call

## [0.0.12] - 2024-02-22

- Added generated files back to git

## [0.0.11] - 2024-02-22

- Lowered meta dependency requirement

## [0.0.10] - 2024-02-22

- Supports supplementary contacts
- Updated gradle project
- Removed generated files from git tracking

## [0.0.9] - 2024-02-08

- Fixed issue with preferences object

## [0.0.8] - 2024-02-08

- Upgraded to APL 0.1.123, allowing for adding supplementary contacts.

## [0.0.7] - 2024-01-25

- Upgraded to APL 0.1.122, emergency calls will now open in the native dialer
- 
## [0.0.6] - 2024-01-25

- Upgraded to APL 0.1.122, emergency calls will now open in the native dialer

## [0.0.5] - 2024-01-24

- Upgraded to APL 0.1.121, allowing emergency calls to be made
- 
## [0.0.4] - 2024-01-24

- Upgraded to APL 0.1.121, allowing emergency calls to be made

## [0.0.3] - 2024-01-18

- Upgraded to iOSPhoneLib 0.1.5, fixing an issue where the iOS dynamic island would not update call duration.

## [0.0.2] - 2024-01-17

- Pinning to a specific version of the IPL

## [0.0.1] - 2024-01-17

- Initial release