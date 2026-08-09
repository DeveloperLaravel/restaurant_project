// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent()';
}


}

/// @nodoc
class $OrderEventCopyWith<$Res>  {
$OrderEventCopyWith(OrderEvent _, $Res Function(OrderEvent) __);
}


/// Adds pattern-matching-related methods to [OrderEvent].
extension OrderEventPatterns on OrderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadRequested value)?  loadRequested,TResult Function( TodayRequested value)?  todayRequested,TResult Function( SearchChanged value)?  searchChanged,TResult Function( CreateRequested value)?  createRequested,TResult Function( CancelRequested value)?  cancelRequested,TResult Function( DeleteRequested value)?  deleteRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadRequested() when loadRequested != null:
return loadRequested(_that);case TodayRequested() when todayRequested != null:
return todayRequested(_that);case SearchChanged() when searchChanged != null:
return searchChanged(_that);case CreateRequested() when createRequested != null:
return createRequested(_that);case CancelRequested() when cancelRequested != null:
return cancelRequested(_that);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadRequested value)  loadRequested,required TResult Function( TodayRequested value)  todayRequested,required TResult Function( SearchChanged value)  searchChanged,required TResult Function( CreateRequested value)  createRequested,required TResult Function( CancelRequested value)  cancelRequested,required TResult Function( DeleteRequested value)  deleteRequested,}){
final _that = this;
switch (_that) {
case LoadRequested():
return loadRequested(_that);case TodayRequested():
return todayRequested(_that);case SearchChanged():
return searchChanged(_that);case CreateRequested():
return createRequested(_that);case CancelRequested():
return cancelRequested(_that);case DeleteRequested():
return deleteRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadRequested value)?  loadRequested,TResult? Function( TodayRequested value)?  todayRequested,TResult? Function( SearchChanged value)?  searchChanged,TResult? Function( CreateRequested value)?  createRequested,TResult? Function( CancelRequested value)?  cancelRequested,TResult? Function( DeleteRequested value)?  deleteRequested,}){
final _that = this;
switch (_that) {
case LoadRequested() when loadRequested != null:
return loadRequested(_that);case TodayRequested() when todayRequested != null:
return todayRequested(_that);case SearchChanged() when searchChanged != null:
return searchChanged(_that);case CreateRequested() when createRequested != null:
return createRequested(_that);case CancelRequested() when cancelRequested != null:
return cancelRequested(_that);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  todayRequested,TResult Function( String query)?  searchChanged,TResult Function( Order order)?  createRequested,TResult Function( int id)?  cancelRequested,TResult Function( int id)?  deleteRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadRequested() when loadRequested != null:
return loadRequested();case TodayRequested() when todayRequested != null:
return todayRequested();case SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CreateRequested() when createRequested != null:
return createRequested(_that.order);case CancelRequested() when cancelRequested != null:
return cancelRequested(_that.id);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  todayRequested,required TResult Function( String query)  searchChanged,required TResult Function( Order order)  createRequested,required TResult Function( int id)  cancelRequested,required TResult Function( int id)  deleteRequested,}) {final _that = this;
switch (_that) {
case LoadRequested():
return loadRequested();case TodayRequested():
return todayRequested();case SearchChanged():
return searchChanged(_that.query);case CreateRequested():
return createRequested(_that.order);case CancelRequested():
return cancelRequested(_that.id);case DeleteRequested():
return deleteRequested(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  todayRequested,TResult? Function( String query)?  searchChanged,TResult? Function( Order order)?  createRequested,TResult? Function( int id)?  cancelRequested,TResult? Function( int id)?  deleteRequested,}) {final _that = this;
switch (_that) {
case LoadRequested() when loadRequested != null:
return loadRequested();case TodayRequested() when todayRequested != null:
return todayRequested();case SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CreateRequested() when createRequested != null:
return createRequested(_that.order);case CancelRequested() when cancelRequested != null:
return cancelRequested(_that.id);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class LoadRequested implements OrderEvent {
  const LoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent.loadRequested()';
}


}




/// @nodoc


class TodayRequested implements OrderEvent {
  const TodayRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent.todayRequested()';
}


}




/// @nodoc


class SearchChanged implements OrderEvent {
  const SearchChanged(this.query);
  

 final  String query;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchChangedCopyWith<SearchChanged> get copyWith => _$SearchChangedCopyWithImpl<SearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'OrderEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchChangedCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $SearchChangedCopyWith(SearchChanged value, $Res Function(SearchChanged) _then) = _$SearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchChangedCopyWithImpl<$Res>
    implements $SearchChangedCopyWith<$Res> {
  _$SearchChangedCopyWithImpl(this._self, this._then);

  final SearchChanged _self;
  final $Res Function(SearchChanged) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreateRequested implements OrderEvent {
  const CreateRequested(this.order);
  

 final  Order order;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateRequestedCopyWith<CreateRequested> get copyWith => _$CreateRequestedCopyWithImpl<CreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateRequested&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode => Object.hash(runtimeType,order);

@override
String toString() {
  return 'OrderEvent.createRequested(order: $order)';
}


}

/// @nodoc
abstract mixin class $CreateRequestedCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $CreateRequestedCopyWith(CreateRequested value, $Res Function(CreateRequested) _then) = _$CreateRequestedCopyWithImpl;
@useResult
$Res call({
 Order order
});


$OrderCopyWith<$Res> get order;

}
/// @nodoc
class _$CreateRequestedCopyWithImpl<$Res>
    implements $CreateRequestedCopyWith<$Res> {
  _$CreateRequestedCopyWithImpl(this._self, this._then);

  final CreateRequested _self;
  final $Res Function(CreateRequested) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(CreateRequested(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get order {
  
  return $OrderCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

/// @nodoc


class CancelRequested implements OrderEvent {
  const CancelRequested(this.id);
  

 final  int id;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelRequestedCopyWith<CancelRequested> get copyWith => _$CancelRequestedCopyWithImpl<CancelRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'OrderEvent.cancelRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $CancelRequestedCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $CancelRequestedCopyWith(CancelRequested value, $Res Function(CancelRequested) _then) = _$CancelRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$CancelRequestedCopyWithImpl<$Res>
    implements $CancelRequestedCopyWith<$Res> {
  _$CancelRequestedCopyWithImpl(this._self, this._then);

  final CancelRequested _self;
  final $Res Function(CancelRequested) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(CancelRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeleteRequested implements OrderEvent {
  const DeleteRequested(this.id);
  

 final  int id;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteRequestedCopyWith<DeleteRequested> get copyWith => _$DeleteRequestedCopyWithImpl<DeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'OrderEvent.deleteRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteRequestedCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $DeleteRequestedCopyWith(DeleteRequested value, $Res Function(DeleteRequested) _then) = _$DeleteRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteRequestedCopyWithImpl<$Res>
    implements $DeleteRequestedCopyWith<$Res> {
  _$DeleteRequestedCopyWithImpl(this._self, this._then);

  final DeleteRequested _self;
  final $Res Function(DeleteRequested) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
