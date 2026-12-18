// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioStats _$AudioStatsFromJson(Map<String, dynamic> json) => _AudioStats(
  incomingLossRate: (json['incomingLossRate'] as num).toDouble(),
  incomingLateRate: (json['incomingLateRate'] as num).toDouble(),
  outgoingLossRate: (json['outgoingLossRate'] as num).toDouble(),
  roundTripDelay: (json['roundTripDelay'] as num).toDouble(),
);

Map<String, dynamic> _$AudioStatsToJson(_AudioStats instance) =>
    <String, dynamic>{
      'incomingLossRate': instance.incomingLossRate,
      'incomingLateRate': instance.incomingLateRate,
      'outgoingLossRate': instance.outgoingLossRate,
      'roundTripDelay': instance.roundTripDelay,
    };
