import 'package:flutter_phone_lib/flutter_phone_lib.dart';
import 'package:flutter_test/flutter_test.dart';

Call _call(AudioStats? stats) => Call(
  remoteNumber: '+31501234567',
  displayName: 'Alice',
  state: CallState.connected,
  direction: CallDirection.outbound,
  duration: 0,
  isOnHold: false,
  uuid: 'uuid',
  mos: 0,
  currentMos: 0,
  audioStats: stats,
  remotePartyHeading: 'Alice',
  remotePartySubheading: '+31501234567',
  prettyDuration: '00:00',
  callId: 'id',
  reason: '',
);

Call _withStats({
  double incomingLoss = 0,
  double incomingLate = 0,
  double outgoingLoss = 0,
  double roundTripDelay = 0,
}) => _call(
  AudioStats(
    incomingLossRate: incomingLoss,
    incomingLateRate: incomingLate,
    outgoingLossRate: outgoingLoss,
    roundTripDelay: roundTripDelay,
  ),
);

void main() {
  test('is unknown before the audio stream has started', () {
    final call = _call(null);

    expect(call.incomingConnectionQuality, ConnectionQuality.unknown);
    expect(call.outgoingConnectionQuality, ConnectionQuality.unknown);
    expect(call.connectionQuality, ConnectionQuality.unknown);
  });

  test('is excellent on a clean connection', () {
    final call = _withStats(roundTripDelay: 0.05);

    expect(call.incomingConnectionQuality, ConnectionQuality.excellent);
    expect(call.outgoingConnectionQuality, ConnectionQuality.excellent);
    expect(call.connectionQuality, ConnectionQuality.excellent);
  });

  test('grades loss at each threshold', () {
    for (final (loss, quality) in [
      (0.99, ConnectionQuality.excellent),
      (1.0, ConnectionQuality.good),
      (3.0, ConnectionQuality.fair),
      (6.0, ConnectionQuality.poor),
      (100.0, ConnectionQuality.poor),
    ]) {
      expect(
        _withStats(outgoingLoss: loss).outgoingConnectionQuality,
        quality,
        reason: '$loss%',
      );
    }
  });

  test('grades round trip delay at each threshold', () {
    for (final (delay, quality) in [
      (0.299, ConnectionQuality.excellent),
      (0.3, ConnectionQuality.good),
      (0.5, ConnectionQuality.fair),
      (0.8, ConnectionQuality.poor),
    ]) {
      final call = _withStats(roundTripDelay: delay);

      expect(call.incomingConnectionQuality, quality, reason: '${delay}s');
      expect(call.outgoingConnectionQuality, quality, reason: '${delay}s');
    }
  });

  test('counts late incoming packets as lost', () {
    final call = _withStats(incomingLoss: 2, incomingLate: 2);

    expect(call.incomingConnectionQuality, ConnectionQuality.fair);
  });

  test('judges each direction on its own loss', () {
    final call = _withStats(incomingLoss: 10, outgoingLoss: 0.5);

    expect(call.incomingConnectionQuality, ConnectionQuality.poor);
    expect(call.outgoingConnectionQuality, ConnectionQuality.excellent);
  });

  test('combines to the worse direction', () {
    expect(
      _withStats(incomingLoss: 4, outgoingLoss: 1.5).connectionQuality,
      ConnectionQuality.fair,
    );
    expect(
      _withStats(incomingLoss: 0.5, outgoingLoss: 7).connectionQuality,
      ConnectionQuality.poor,
    );
  });

  test('takes the worse of loss and delay', () {
    final call = _withStats(incomingLoss: 0.5, roundTripDelay: 0.6);

    expect(call.incomingConnectionQuality, ConnectionQuality.fair);
  });
}
