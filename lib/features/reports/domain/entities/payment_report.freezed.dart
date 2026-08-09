// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentReport {

 int get cashMilli; int get cardMilli;
/// Create a copy of PaymentReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentReportCopyWith<PaymentReport> get copyWith => _$PaymentReportCopyWithImpl<PaymentReport>(this as PaymentReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentReport&&(identical(other.cashMilli, cashMilli) || other.cashMilli == cashMilli)&&(identical(other.cardMilli, cardMilli) || other.cardMilli == cardMilli));
}


@override
int get hashCode => Object.hash(runtimeType,cashMilli,cardMilli);

@override
String toString() {
  return 'PaymentReport(cashMilli: $cashMilli, cardMilli: $cardMilli)';
}


}

/// @nodoc
abstract mixin class $PaymentReportCopyWith<$Res>  {
  factory $PaymentReportCopyWith(PaymentReport value, $Res Function(PaymentReport) _then) = _$PaymentReportCopyWithImpl;
@useResult
$Res call({
 int cashMilli, int cardMilli
});




}
/// @nodoc
class _$PaymentReportCopyWithImpl<$Res>
    implements $PaymentReportCopyWith<$Res> {
  _$PaymentReportCopyWithImpl(this._self, this._then);

  final PaymentReport _self;
  final $Res Function(PaymentReport) _then;

/// Create a copy of PaymentReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cashMilli = null,Object? cardMilli = null,}) {
  return _then(_self.copyWith(
cashMilli: null == cashMilli ? _self.cashMilli : cashMilli // ignore: cast_nullable_to_non_nullable
as int,cardMilli: null == cardMilli ? _self.cardMilli : cardMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentReport].
extension PaymentReportPatterns on PaymentReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentReport value)  $default,){
final _that = this;
switch (_that) {
case _PaymentReport():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentReport value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cashMilli,  int cardMilli)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentReport() when $default != null:
return $default(_that.cashMilli,_that.cardMilli);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cashMilli,  int cardMilli)  $default,) {final _that = this;
switch (_that) {
case _PaymentReport():
return $default(_that.cashMilli,_that.cardMilli);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cashMilli,  int cardMilli)?  $default,) {final _that = this;
switch (_that) {
case _PaymentReport() when $default != null:
return $default(_that.cashMilli,_that.cardMilli);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentReport extends PaymentReport {
  const _PaymentReport({this.cashMilli = 0, this.cardMilli = 0}): super._();
  

@override@JsonKey() final  int cashMilli;
@override@JsonKey() final  int cardMilli;

/// Create a copy of PaymentReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentReportCopyWith<_PaymentReport> get copyWith => __$PaymentReportCopyWithImpl<_PaymentReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentReport&&(identical(other.cashMilli, cashMilli) || other.cashMilli == cashMilli)&&(identical(other.cardMilli, cardMilli) || other.cardMilli == cardMilli));
}


@override
int get hashCode => Object.hash(runtimeType,cashMilli,cardMilli);

@override
String toString() {
  return 'PaymentReport(cashMilli: $cashMilli, cardMilli: $cardMilli)';
}


}

/// @nodoc
abstract mixin class _$PaymentReportCopyWith<$Res> implements $PaymentReportCopyWith<$Res> {
  factory _$PaymentReportCopyWith(_PaymentReport value, $Res Function(_PaymentReport) _then) = __$PaymentReportCopyWithImpl;
@override @useResult
$Res call({
 int cashMilli, int cardMilli
});




}
/// @nodoc
class __$PaymentReportCopyWithImpl<$Res>
    implements _$PaymentReportCopyWith<$Res> {
  __$PaymentReportCopyWithImpl(this._self, this._then);

  final _PaymentReport _self;
  final $Res Function(_PaymentReport) _then;

/// Create a copy of PaymentReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cashMilli = null,Object? cardMilli = null,}) {
  return _then(_PaymentReport(
cashMilli: null == cashMilli ? _self.cashMilli : cashMilli // ignore: cast_nullable_to_non_nullable
as int,cardMilli: null == cardMilli ? _self.cardMilli : cardMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
