// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioStats {

/// The percentage of incoming audio packets that were lost, since the
/// last report.
 double get incomingLossRate;/// The percentage of incoming audio packets that arrived too late to be
/// played, since the last report.
 double get incomingLateRate;/// The percentage of outgoing audio packets that the other side reported
/// lost, since its last report.
 double get outgoingLossRate;/// The round trip delay in seconds.
 double get roundTripDelay;
/// Create a copy of AudioStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioStatsCopyWith<AudioStats> get copyWith => _$AudioStatsCopyWithImpl<AudioStats>(this as AudioStats, _$identity);

  /// Serializes this AudioStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioStats&&(identical(other.incomingLossRate, _this.incomingLossRate) || other.incomingLossRate == _this.incomingLossRate)&&(identical(other.incomingLateRate, _this.incomingLateRate) || other.incomingLateRate == _this.incomingLateRate)&&(identical(other.outgoingLossRate, _this.outgoingLossRate) || other.outgoingLossRate == _this.outgoingLossRate)&&(identical(other.roundTripDelay, _this.roundTripDelay) || other.roundTripDelay == _this.roundTripDelay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioStats;
  return Object.hash(runtimeType,_this.incomingLossRate,_this.incomingLateRate,_this.outgoingLossRate,_this.roundTripDelay);
}

@override
String toString() {
  final _this = this as AudioStats;
  return 'AudioStats(incomingLossRate: ${_this.incomingLossRate}, incomingLateRate: ${_this.incomingLateRate}, outgoingLossRate: ${_this.outgoingLossRate}, roundTripDelay: ${_this.roundTripDelay})';
}


}

/// @nodoc
abstract mixin class $AudioStatsCopyWith<$Res>  {
  factory $AudioStatsCopyWith(AudioStats value, $Res Function(AudioStats) _then) = _$AudioStatsCopyWithImpl;
@useResult
$Res call({
 double incomingLossRate, double incomingLateRate, double outgoingLossRate, double roundTripDelay
});




}
/// @nodoc
class _$AudioStatsCopyWithImpl<$Res>
    implements $AudioStatsCopyWith<$Res> {
  _$AudioStatsCopyWithImpl(this._self, this._then);

  final AudioStats _self;
  final $Res Function(AudioStats) _then;

/// Create a copy of AudioStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? incomingLossRate = null,Object? incomingLateRate = null,Object? outgoingLossRate = null,Object? roundTripDelay = null,}) {
  return _then(AudioStats(
incomingLossRate: null == incomingLossRate ? _self.incomingLossRate : incomingLossRate // ignore: cast_nullable_to_non_nullable
as double,incomingLateRate: null == incomingLateRate ? _self.incomingLateRate : incomingLateRate // ignore: cast_nullable_to_non_nullable
as double,outgoingLossRate: null == outgoingLossRate ? _self.outgoingLossRate : outgoingLossRate // ignore: cast_nullable_to_non_nullable
as double,roundTripDelay: null == roundTripDelay ? _self.roundTripDelay : roundTripDelay // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioStats].
extension AudioStatsPatterns on AudioStats {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioStats() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioStats value)  $default,){
final _that = this;
switch (_that) {
case _AudioStats():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioStats value)?  $default,){
final _that = this;
switch (_that) {
case _AudioStats() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double incomingLossRate,  double incomingLateRate,  double outgoingLossRate,  double roundTripDelay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioStats() when $default != null:
return $default(_that.incomingLossRate,_that.incomingLateRate,_that.outgoingLossRate,_that.roundTripDelay);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double incomingLossRate,  double incomingLateRate,  double outgoingLossRate,  double roundTripDelay)  $default,) {final _that = this;
switch (_that) {
case _AudioStats():
return $default(_that.incomingLossRate,_that.incomingLateRate,_that.outgoingLossRate,_that.roundTripDelay);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double incomingLossRate,  double incomingLateRate,  double outgoingLossRate,  double roundTripDelay)?  $default,) {final _that = this;
switch (_that) {
case _AudioStats() when $default != null:
return $default(_that.incomingLossRate,_that.incomingLateRate,_that.outgoingLossRate,_that.roundTripDelay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioStats implements AudioStats {
  const _AudioStats({required this.incomingLossRate, required this.incomingLateRate, required this.outgoingLossRate, required this.roundTripDelay});
  factory _AudioStats.fromJson(Map<String, dynamic> json) => _$AudioStatsFromJson(json);

/// The percentage of incoming audio packets that were lost, since the
/// last report.
@override final  double incomingLossRate;
/// The percentage of incoming audio packets that arrived too late to be
/// played, since the last report.
@override final  double incomingLateRate;
/// The percentage of outgoing audio packets that the other side reported
/// lost, since its last report.
@override final  double outgoingLossRate;
/// The round trip delay in seconds.
@override final  double roundTripDelay;

/// Create a copy of AudioStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioStatsCopyWith<_AudioStats> get copyWith => __$AudioStatsCopyWithImpl<_AudioStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioStats&&(identical(other.incomingLossRate, incomingLossRate) || other.incomingLossRate == incomingLossRate)&&(identical(other.incomingLateRate, incomingLateRate) || other.incomingLateRate == incomingLateRate)&&(identical(other.outgoingLossRate, outgoingLossRate) || other.outgoingLossRate == outgoingLossRate)&&(identical(other.roundTripDelay, roundTripDelay) || other.roundTripDelay == roundTripDelay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,incomingLossRate,incomingLateRate,outgoingLossRate,roundTripDelay);
}

@override
String toString() {
    return 'AudioStats(incomingLossRate: $incomingLossRate, incomingLateRate: $incomingLateRate, outgoingLossRate: $outgoingLossRate, roundTripDelay: $roundTripDelay)';
}


}

/// @nodoc
abstract mixin class _$AudioStatsCopyWith<$Res> implements $AudioStatsCopyWith<$Res> {
  factory _$AudioStatsCopyWith(_AudioStats value, $Res Function(_AudioStats) _then) = __$AudioStatsCopyWithImpl;
@override @useResult
$Res call({
 double incomingLossRate, double incomingLateRate, double outgoingLossRate, double roundTripDelay
});




}
/// @nodoc
class __$AudioStatsCopyWithImpl<$Res>
    implements _$AudioStatsCopyWith<$Res> {
  __$AudioStatsCopyWithImpl(this._self, this._then);

  final _AudioStats _self;
  final $Res Function(_AudioStats) _then;

/// Create a copy of AudioStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? incomingLossRate = null,Object? incomingLateRate = null,Object? outgoingLossRate = null,Object? roundTripDelay = null,}) {
  return _then(_AudioStats(
incomingLossRate: null == incomingLossRate ? _self.incomingLossRate : incomingLossRate // ignore: cast_nullable_to_non_nullable
as double,incomingLateRate: null == incomingLateRate ? _self.incomingLateRate : incomingLateRate // ignore: cast_nullable_to_non_nullable
as double,outgoingLossRate: null == outgoingLossRate ? _self.outgoingLossRate : outgoingLossRate // ignore: cast_nullable_to_non_nullable
as double,roundTripDelay: null == roundTripDelay ? _self.roundTripDelay : roundTripDelay // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
