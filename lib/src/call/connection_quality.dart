import 'audio_stats.dart';
import 'call.dart';

/// A broad judgement of how well audio gets through on a call, from worst
/// to best: [poor], [fair], [good], [excellent].
enum ConnectionQuality {
  /// The audio stream hasn't started yet, so there are no stats to judge.
  unknown,
  excellent,
  good,
  fair,
  poor;

  /// [percentage] is lost or late packets, from 0 to 100. The thresholds
  /// follow common VoIP guidance: from about 1% loss it can be heard, and
  /// beyond about 5% speech becomes hard to follow.
  static ConnectionQuality _fromLoss(double percentage) => switch (percentage) {
    < 1 => excellent,
    < 3 => good,
    < 6 => fair,
    _ => poor,
  };

  /// From around 300 ms round trip people start talking over each other.
  static ConnectionQuality _fromRoundTripDelay(double seconds) =>
      switch (seconds) {
        < 0.3 => excellent,
        < 0.5 => good,
        < 0.8 => fair,
        _ => poor,
      };

  ConnectionQuality _worst(ConnectionQuality other) =>
      index >= other.index ? this : other;
}

extension CallConnectionQuality on Call {
  /// How well the user hears the other party: incoming packets that were
  /// lost or arrived too late, and the delay.
  ConnectionQuality get incomingConnectionQuality {
    final stats = audioStats;
    if (stats == null) return ConnectionQuality.unknown;

    return ConnectionQuality._fromLoss(
      stats.incomingLossRate + stats.incomingLateRate,
    )._worst(_delayQuality(stats));
  }

  /// How well the other party hears the user: outgoing packets the other
  /// side reported lost, and the delay. This can also suffer from the other
  /// party's own network.
  ConnectionQuality get outgoingConnectionQuality {
    final stats = audioStats;
    if (stats == null) return ConnectionQuality.unknown;

    return ConnectionQuality._fromLoss(stats.outgoingLossRate)
        ._worst(_delayQuality(stats));
  }

  /// The worse of [incomingConnectionQuality] and
  /// [outgoingConnectionQuality].
  ConnectionQuality get connectionQuality =>
      incomingConnectionQuality._worst(outgoingConnectionQuality);

  static ConnectionQuality _delayQuality(AudioStats stats) =>
      ConnectionQuality._fromRoundTripDelay(stats.roundTripDelay);
}
