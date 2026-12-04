import 'dart:async';

import 'package:flutter/services.dart';

import 'audio/audio_manager.dart';
import 'call/call_actions.dart';
import 'call/calls.dart';
import 'call_session_state.dart';
import 'configuration/auth.dart';
import 'configuration/preferences.dart';
import 'events/event.dart';
import 'util/cast_recursive.dart';

class PhoneLib {
  /// For internal use only.
  static const MethodChannel channel = MethodChannel(
    'org.openvoipalliance.flutterphonelib/foreground',
  );

  static PhoneLib? _instance;

  static PhoneLib get instance => _instance!;

  final CallActions actions = CallActions();

  final Calls calls = Calls();

  final AudioManager audio = AudioManager();

  final void Function()? _onMissedCallNotificationPressed;

  // True if we added a listener to the EventsManager on the Kotlin side. We
  // only need one listener there, and propagate the events to all listeners
  // here.
  bool _addedListenerToPil = false;

  late StreamController<Event> _eventsController;

  // This is a type of `EventManager` in the PIL. Since it's nicer to
  // use Streams in Dart, and no future functionality in that class
  // is expected, this is a Stream on the Dart side.
  Stream<Event> get events => _eventsController.stream;

  PhoneLib(this._onMissedCallNotificationPressed) {
    if (_instance == null) {
      _instance = this;
    } else {
      throw StateError('Only one instance of the PhoneLib is supported.');
    }

    channel.setMethodCallHandler(_onMethodCall);

    _eventsController = StreamController.broadcast(
      onListen: () async {
        if (!_addedListenerToPil) {
          _addedListenerToPil = true;
          await channel.invokeMethod('EventsManager.listen');
        }
      },
      onCancel: () async {
        if (_addedListenerToPil && !_eventsController.hasListener) {
          _addedListenerToPil = false;
          await channel.invokeMethod('EventsManager.stopListening');
        }
      },
    );
  }

  Future<dynamic> _onMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onEvent':
        final argument = (call.arguments as Map).castRecursively();
        _onEvent(Event.fromJson(argument));
        return;
      case 'onMissedCallNotificationPressed':
        _onMissedCallNotificationPressed?.call();
        return;
    }
  }

  Future<void> start(Preferences preferences, Auth auth) => channel
      .invokeMethod('PhoneLib.start', [preferences.toJson(), auth.toJson()]);

  /// Removes the SIP registration from the server. Completes once the server
  /// has confirmed or after a short timeout, e.g. when there is no network.
  ///
  /// [stop] and [close] don't wait for the server, so call this first when
  /// logging out to make sure the registration is removed.
  Future<void> unregister() => channel.invokeMethod('PhoneLib.unregister');

  Future<void> stop() => channel.invokeMethod('PhoneLib.stop');

  /// Closes this [PhoneLib] instance for good. As opposed to [stop], [start]
  /// should not be called again, instead you should create a new instance.
  ///
  /// You don't need to call [stop] before closing, it's handled here.
  Future<void> close() async {
    try {
      await stop();
    } finally {
      channel.setMethodCallHandler(null);
      _instance = null;
    }
  }

  Future<void> updatePreferences(Preferences preferences) => channel
      .invokeMethod('PhoneLib.updatePreferences', [preferences.toJson()]);

  Future<void> call(String number) =>
      channel.invokeMethod('PhoneLib.call', number);

  /// Whether the SIP account is currently registered with the server.
  Future<bool> get isRegistered async =>
      await channel.invokeMethod<bool>('PhoneLib.isRegistered') ?? false;

  /// The version of the underlying linphone SDK.
  Future<String> get linphoneVersion async =>
      await channel.invokeMethod<String>('PhoneLib.linphoneVersion') ?? '';

  Future<CallSessionState> get sessionState async => CallSessionState.fromJson(
    await channel
        .invokeMethod('PhoneLib.sessionState')
        .then((v) => (v as Map).cast()),
  );

  Future<void> performEchoCancellationCalibration() =>
      channel.invokeMethod('PhoneLib.performEchoCancellationCalibration');

  /// Play a DTMF tone locally without sending it over the network.
  ///
  /// [digit] The DTMF digit to play ('0'-'9', '#', '*').
  /// Must be exactly one character.
  ///
  /// Throws [ArgumentError] if [digit] is not exactly one character.
  Future<void> playToneLocally(String digit) {
    if (digit.length != 1) {
      throw ArgumentError('digit must be exactly one character, got: "$digit"');
    }
    return channel.invokeMethod('PhoneLib.playToneLocally', digit);
  }

  void _onEvent(Event event) => _eventsController.add(event);
}
