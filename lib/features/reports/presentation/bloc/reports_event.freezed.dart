// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent()';
}


}

/// @nodoc
class $ReportsEventCopyWith<$Res>  {
$ReportsEventCopyWith(ReportsEvent _, $Res Function(ReportsEvent) __);
}


/// Adds pattern-matching-related methods to [ReportsEvent].
extension ReportsEventPatterns on ReportsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReportsLoadRequested value)?  loadRequested,TResult Function( ReportsRefreshRequested value)?  refreshRequested,TResult Function( ReportsPeriodChanged value)?  periodChanged,TResult Function( ReportsDateRangeChanged value)?  dateRangeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReportsLoadRequested() when loadRequested != null:
return loadRequested(_that);case ReportsRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case ReportsPeriodChanged() when periodChanged != null:
return periodChanged(_that);case ReportsDateRangeChanged() when dateRangeChanged != null:
return dateRangeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReportsLoadRequested value)  loadRequested,required TResult Function( ReportsRefreshRequested value)  refreshRequested,required TResult Function( ReportsPeriodChanged value)  periodChanged,required TResult Function( ReportsDateRangeChanged value)  dateRangeChanged,}){
final _that = this;
switch (_that) {
case ReportsLoadRequested():
return loadRequested(_that);case ReportsRefreshRequested():
return refreshRequested(_that);case ReportsPeriodChanged():
return periodChanged(_that);case ReportsDateRangeChanged():
return dateRangeChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReportsLoadRequested value)?  loadRequested,TResult? Function( ReportsRefreshRequested value)?  refreshRequested,TResult? Function( ReportsPeriodChanged value)?  periodChanged,TResult? Function( ReportsDateRangeChanged value)?  dateRangeChanged,}){
final _that = this;
switch (_that) {
case ReportsLoadRequested() when loadRequested != null:
return loadRequested(_that);case ReportsRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case ReportsPeriodChanged() when periodChanged != null:
return periodChanged(_that);case ReportsDateRangeChanged() when dateRangeChanged != null:
return dateRangeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  refreshRequested,TResult Function( ReportPeriod period)?  periodChanged,TResult Function( DateTime from,  DateTime to)?  dateRangeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReportsLoadRequested() when loadRequested != null:
return loadRequested();case ReportsRefreshRequested() when refreshRequested != null:
return refreshRequested();case ReportsPeriodChanged() when periodChanged != null:
return periodChanged(_that.period);case ReportsDateRangeChanged() when dateRangeChanged != null:
return dateRangeChanged(_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  refreshRequested,required TResult Function( ReportPeriod period)  periodChanged,required TResult Function( DateTime from,  DateTime to)  dateRangeChanged,}) {final _that = this;
switch (_that) {
case ReportsLoadRequested():
return loadRequested();case ReportsRefreshRequested():
return refreshRequested();case ReportsPeriodChanged():
return periodChanged(_that.period);case ReportsDateRangeChanged():
return dateRangeChanged(_that.from,_that.to);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  refreshRequested,TResult? Function( ReportPeriod period)?  periodChanged,TResult? Function( DateTime from,  DateTime to)?  dateRangeChanged,}) {final _that = this;
switch (_that) {
case ReportsLoadRequested() when loadRequested != null:
return loadRequested();case ReportsRefreshRequested() when refreshRequested != null:
return refreshRequested();case ReportsPeriodChanged() when periodChanged != null:
return periodChanged(_that.period);case ReportsDateRangeChanged() when dateRangeChanged != null:
return dateRangeChanged(_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc


class ReportsLoadRequested implements ReportsEvent {
  const ReportsLoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.loadRequested()';
}


}




/// @nodoc


class ReportsRefreshRequested implements ReportsEvent {
  const ReportsRefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.refreshRequested()';
}


}




/// @nodoc


class ReportsPeriodChanged implements ReportsEvent {
  const ReportsPeriodChanged(this.period);
  

 final  ReportPeriod period;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsPeriodChangedCopyWith<ReportsPeriodChanged> get copyWith => _$ReportsPeriodChangedCopyWithImpl<ReportsPeriodChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsPeriodChanged&&(identical(other.period, period) || other.period == period));
}


@override
int get hashCode => Object.hash(runtimeType,period);

@override
String toString() {
  return 'ReportsEvent.periodChanged(period: $period)';
}


}

/// @nodoc
abstract mixin class $ReportsPeriodChangedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $ReportsPeriodChangedCopyWith(ReportsPeriodChanged value, $Res Function(ReportsPeriodChanged) _then) = _$ReportsPeriodChangedCopyWithImpl;
@useResult
$Res call({
 ReportPeriod period
});




}
/// @nodoc
class _$ReportsPeriodChangedCopyWithImpl<$Res>
    implements $ReportsPeriodChangedCopyWith<$Res> {
  _$ReportsPeriodChangedCopyWithImpl(this._self, this._then);

  final ReportsPeriodChanged _self;
  final $Res Function(ReportsPeriodChanged) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? period = null,}) {
  return _then(ReportsPeriodChanged(
null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as ReportPeriod,
  ));
}


}

/// @nodoc


class ReportsDateRangeChanged implements ReportsEvent {
  const ReportsDateRangeChanged({required this.from, required this.to});
  

 final  DateTime from;
 final  DateTime to;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsDateRangeChangedCopyWith<ReportsDateRangeChanged> get copyWith => _$ReportsDateRangeChangedCopyWithImpl<ReportsDateRangeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsDateRangeChanged&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'ReportsEvent.dateRangeChanged(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $ReportsDateRangeChangedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $ReportsDateRangeChangedCopyWith(ReportsDateRangeChanged value, $Res Function(ReportsDateRangeChanged) _then) = _$ReportsDateRangeChangedCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime to
});




}
/// @nodoc
class _$ReportsDateRangeChangedCopyWithImpl<$Res>
    implements $ReportsDateRangeChangedCopyWith<$Res> {
  _$ReportsDateRangeChangedCopyWithImpl(this._self, this._then);

  final ReportsDateRangeChanged _self;
  final $Res Function(ReportsDateRangeChanged) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(ReportsDateRangeChanged(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
