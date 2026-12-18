// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Call {

 String get remoteNumber; String get displayName;@CallStateConverter() CallState get state;@CallDirectionConverter() CallDirection get direction; int get duration; bool get isOnHold; String get uuid; double get mos; double get currentMos;/// Null until the audio stream has started.
 AudioStats? get audioStats; Contact? get contact; String get remotePartyHeading; String get remotePartySubheading; String get prettyDuration; String get callId; String get reason;
/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallCopyWith<Call> get copyWith => _$CallCopyWithImpl<Call>(this as Call, _$identity);

  /// Serializes this Call to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Call;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Call&&(identical(other.remoteNumber, _this.remoteNumber) || other.remoteNumber == _this.remoteNumber)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.isOnHold, _this.isOnHold) || other.isOnHold == _this.isOnHold)&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.mos, _this.mos) || other.mos == _this.mos)&&(identical(other.currentMos, _this.currentMos) || other.currentMos == _this.currentMos)&&(identical(other.audioStats, _this.audioStats) || other.audioStats == _this.audioStats)&&(identical(other.contact, _this.contact) || other.contact == _this.contact)&&(identical(other.remotePartyHeading, _this.remotePartyHeading) || other.remotePartyHeading == _this.remotePartyHeading)&&(identical(other.remotePartySubheading, _this.remotePartySubheading) || other.remotePartySubheading == _this.remotePartySubheading)&&(identical(other.prettyDuration, _this.prettyDuration) || other.prettyDuration == _this.prettyDuration)&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Call;
  return Object.hash(runtimeType,_this.remoteNumber,_this.displayName,_this.state,_this.direction,_this.duration,_this.isOnHold,_this.uuid,_this.mos,_this.currentMos,_this.audioStats,_this.contact,_this.remotePartyHeading,_this.remotePartySubheading,_this.prettyDuration,_this.callId,_this.reason);
}

@override
String toString() {
  final _this = this as Call;
  return 'Call(remoteNumber: ${_this.remoteNumber}, displayName: ${_this.displayName}, state: ${_this.state}, direction: ${_this.direction}, duration: ${_this.duration}, isOnHold: ${_this.isOnHold}, uuid: ${_this.uuid}, mos: ${_this.mos}, currentMos: ${_this.currentMos}, audioStats: ${_this.audioStats}, contact: ${_this.contact}, remotePartyHeading: ${_this.remotePartyHeading}, remotePartySubheading: ${_this.remotePartySubheading}, prettyDuration: ${_this.prettyDuration}, callId: ${_this.callId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $CallCopyWith<$Res>  {
  factory $CallCopyWith(Call value, $Res Function(Call) _then) = _$CallCopyWithImpl;
@useResult
$Res call({
 String remoteNumber, String displayName,@CallStateConverter() CallState state,@CallDirectionConverter() CallDirection direction, int duration, bool isOnHold, String uuid, double mos, double currentMos, AudioStats? audioStats, Contact? contact, String remotePartyHeading, String remotePartySubheading, String prettyDuration, String callId, String reason
});


$AudioStatsCopyWith<$Res>? get audioStats;

}
/// @nodoc
class _$CallCopyWithImpl<$Res>
    implements $CallCopyWith<$Res> {
  _$CallCopyWithImpl(this._self, this._then);

  final Call _self;
  final $Res Function(Call) _then;

/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remoteNumber = null,Object? displayName = null,Object? state = null,Object? direction = null,Object? duration = null,Object? isOnHold = null,Object? uuid = null,Object? mos = null,Object? currentMos = null,Object? audioStats = freezed,Object? contact = freezed,Object? remotePartyHeading = null,Object? remotePartySubheading = null,Object? prettyDuration = null,Object? callId = null,Object? reason = null,}) {
  return _then(Call(
remoteNumber: null == remoteNumber ? _self.remoteNumber : remoteNumber // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CallState,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as CallDirection,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,isOnHold: null == isOnHold ? _self.isOnHold : isOnHold // ignore: cast_nullable_to_non_nullable
as bool,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,mos: null == mos ? _self.mos : mos // ignore: cast_nullable_to_non_nullable
as double,currentMos: null == currentMos ? _self.currentMos : currentMos // ignore: cast_nullable_to_non_nullable
as double,audioStats: freezed == audioStats ? _self.audioStats : audioStats // ignore: cast_nullable_to_non_nullable
as AudioStats?,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Contact?,remotePartyHeading: null == remotePartyHeading ? _self.remotePartyHeading : remotePartyHeading // ignore: cast_nullable_to_non_nullable
as String,remotePartySubheading: null == remotePartySubheading ? _self.remotePartySubheading : remotePartySubheading // ignore: cast_nullable_to_non_nullable
as String,prettyDuration: null == prettyDuration ? _self.prettyDuration : prettyDuration // ignore: cast_nullable_to_non_nullable
as String,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioStatsCopyWith<$Res>? get audioStats {
    if (_self.audioStats == null) {
    return null;
  }

  return $AudioStatsCopyWith<$Res>(_self.audioStats!, (value) {
    return _then(_self.copyWith(audioStats: value));
  });
}
}


/// Adds pattern-matching-related methods to [Call].
extension CallPatterns on Call {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Call value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Call() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Call value)  $default,){
final _that = this;
switch (_that) {
case _Call():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Call value)?  $default,){
final _that = this;
switch (_that) {
case _Call() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String remoteNumber,  String displayName, @CallStateConverter()  CallState state, @CallDirectionConverter()  CallDirection direction,  int duration,  bool isOnHold,  String uuid,  double mos,  double currentMos,  AudioStats? audioStats,  Contact? contact,  String remotePartyHeading,  String remotePartySubheading,  String prettyDuration,  String callId,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Call() when $default != null:
return $default(_that.remoteNumber,_that.displayName,_that.state,_that.direction,_that.duration,_that.isOnHold,_that.uuid,_that.mos,_that.currentMos,_that.audioStats,_that.contact,_that.remotePartyHeading,_that.remotePartySubheading,_that.prettyDuration,_that.callId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String remoteNumber,  String displayName, @CallStateConverter()  CallState state, @CallDirectionConverter()  CallDirection direction,  int duration,  bool isOnHold,  String uuid,  double mos,  double currentMos,  AudioStats? audioStats,  Contact? contact,  String remotePartyHeading,  String remotePartySubheading,  String prettyDuration,  String callId,  String reason)  $default,) {final _that = this;
switch (_that) {
case _Call():
return $default(_that.remoteNumber,_that.displayName,_that.state,_that.direction,_that.duration,_that.isOnHold,_that.uuid,_that.mos,_that.currentMos,_that.audioStats,_that.contact,_that.remotePartyHeading,_that.remotePartySubheading,_that.prettyDuration,_that.callId,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String remoteNumber,  String displayName, @CallStateConverter()  CallState state, @CallDirectionConverter()  CallDirection direction,  int duration,  bool isOnHold,  String uuid,  double mos,  double currentMos,  AudioStats? audioStats,  Contact? contact,  String remotePartyHeading,  String remotePartySubheading,  String prettyDuration,  String callId,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _Call() when $default != null:
return $default(_that.remoteNumber,_that.displayName,_that.state,_that.direction,_that.duration,_that.isOnHold,_that.uuid,_that.mos,_that.currentMos,_that.audioStats,_that.contact,_that.remotePartyHeading,_that.remotePartySubheading,_that.prettyDuration,_that.callId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Call implements Call {
  const _Call({required this.remoteNumber, required this.displayName, @CallStateConverter() required this.state, @CallDirectionConverter() required this.direction, required this.duration, required this.isOnHold, required this.uuid, required this.mos, required this.currentMos, this.audioStats, this.contact, required this.remotePartyHeading, required this.remotePartySubheading, required this.prettyDuration, required this.callId, required this.reason});
  factory _Call.fromJson(Map<String, dynamic> json) => _$CallFromJson(json);

@override final  String remoteNumber;
@override final  String displayName;
@override@CallStateConverter() final  CallState state;
@override@CallDirectionConverter() final  CallDirection direction;
@override final  int duration;
@override final  bool isOnHold;
@override final  String uuid;
@override final  double mos;
@override final  double currentMos;
/// Null until the audio stream has started.
@override final  AudioStats? audioStats;
@override final  Contact? contact;
@override final  String remotePartyHeading;
@override final  String remotePartySubheading;
@override final  String prettyDuration;
@override final  String callId;
@override final  String reason;

/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallCopyWith<_Call> get copyWith => __$CallCopyWithImpl<_Call>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Call&&(identical(other.remoteNumber, remoteNumber) || other.remoteNumber == remoteNumber)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.state, state) || other.state == state)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.isOnHold, isOnHold) || other.isOnHold == isOnHold)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.mos, mos) || other.mos == mos)&&(identical(other.currentMos, currentMos) || other.currentMos == currentMos)&&(identical(other.audioStats, audioStats) || other.audioStats == audioStats)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.remotePartyHeading, remotePartyHeading) || other.remotePartyHeading == remotePartyHeading)&&(identical(other.remotePartySubheading, remotePartySubheading) || other.remotePartySubheading == remotePartySubheading)&&(identical(other.prettyDuration, prettyDuration) || other.prettyDuration == prettyDuration)&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,remoteNumber,displayName,state,direction,duration,isOnHold,uuid,mos,currentMos,audioStats,contact,remotePartyHeading,remotePartySubheading,prettyDuration,callId,reason);
}

@override
String toString() {
    return 'Call(remoteNumber: $remoteNumber, displayName: $displayName, state: $state, direction: $direction, duration: $duration, isOnHold: $isOnHold, uuid: $uuid, mos: $mos, currentMos: $currentMos, audioStats: $audioStats, contact: $contact, remotePartyHeading: $remotePartyHeading, remotePartySubheading: $remotePartySubheading, prettyDuration: $prettyDuration, callId: $callId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CallCopyWith<$Res> implements $CallCopyWith<$Res> {
  factory _$CallCopyWith(_Call value, $Res Function(_Call) _then) = __$CallCopyWithImpl;
@override @useResult
$Res call({
 String remoteNumber, String displayName,@CallStateConverter() CallState state,@CallDirectionConverter() CallDirection direction, int duration, bool isOnHold, String uuid, double mos, double currentMos, AudioStats? audioStats, Contact? contact, String remotePartyHeading, String remotePartySubheading, String prettyDuration, String callId, String reason
});


@override $AudioStatsCopyWith<$Res>? get audioStats;

}
/// @nodoc
class __$CallCopyWithImpl<$Res>
    implements _$CallCopyWith<$Res> {
  __$CallCopyWithImpl(this._self, this._then);

  final _Call _self;
  final $Res Function(_Call) _then;

/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remoteNumber = null,Object? displayName = null,Object? state = null,Object? direction = null,Object? duration = null,Object? isOnHold = null,Object? uuid = null,Object? mos = null,Object? currentMos = null,Object? audioStats = freezed,Object? contact = freezed,Object? remotePartyHeading = null,Object? remotePartySubheading = null,Object? prettyDuration = null,Object? callId = null,Object? reason = null,}) {
  return _then(_Call(
remoteNumber: null == remoteNumber ? _self.remoteNumber : remoteNumber // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CallState,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as CallDirection,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,isOnHold: null == isOnHold ? _self.isOnHold : isOnHold // ignore: cast_nullable_to_non_nullable
as bool,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,mos: null == mos ? _self.mos : mos // ignore: cast_nullable_to_non_nullable
as double,currentMos: null == currentMos ? _self.currentMos : currentMos // ignore: cast_nullable_to_non_nullable
as double,audioStats: freezed == audioStats ? _self.audioStats : audioStats // ignore: cast_nullable_to_non_nullable
as AudioStats?,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Contact?,remotePartyHeading: null == remotePartyHeading ? _self.remotePartyHeading : remotePartyHeading // ignore: cast_nullable_to_non_nullable
as String,remotePartySubheading: null == remotePartySubheading ? _self.remotePartySubheading : remotePartySubheading // ignore: cast_nullable_to_non_nullable
as String,prettyDuration: null == prettyDuration ? _self.prettyDuration : prettyDuration // ignore: cast_nullable_to_non_nullable
as String,callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Call
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioStatsCopyWith<$Res>? get audioStats {
    if (_self.audioStats == null) {
    return null;
  }

  return $AudioStatsCopyWith<$Res>(_self.audioStats!, (value) {
    return _then(_self.copyWith(audioStats: value));
  });
}
}

// dart format on
