import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_stats.freezed.dart';
part 'audio_stats.g.dart';

/// What the MOS condenses into one rating, kept apart so the audio the user
/// hears can be told from the audio the other party hears.
@freezed
sealed class AudioStats with _$AudioStats {
  const factory AudioStats({
    /// The percentage of incoming audio packets that were lost, since the
    /// last report.
    required double incomingLossRate,

    /// The percentage of incoming audio packets that arrived too late to be
    /// played, since the last report.
    required double incomingLateRate,

    /// The percentage of outgoing audio packets that the other side reported
    /// lost, since its last report.
    required double outgoingLossRate,

    /// The round trip delay in seconds.
    required double roundTripDelay,
  }) = _AudioStats;

  factory AudioStats.fromJson(Map<String, dynamic> json) =>
      _$AudioStatsFromJson(json);
}
