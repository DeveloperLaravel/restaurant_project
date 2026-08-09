// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryEvent()';
}


}

/// @nodoc
class $CategoryEventCopyWith<$Res>  {
$CategoryEventCopyWith(CategoryEvent _, $Res Function(CategoryEvent) __);
}


/// Adds pattern-matching-related methods to [CategoryEvent].
extension CategoryEventPatterns on CategoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoryLoadRequested value)?  loadRequested,TResult Function( CategoryRefreshRequested value)?  refreshRequested,TResult Function( CategorySearchChanged value)?  searchChanged,TResult Function( CategoryCreateRequested value)?  createRequested,TResult Function( CategoryUpdateRequested value)?  updateRequested,TResult Function( CategoryStatusChanged value)?  statusChanged,TResult Function( CategoryDeleteRequested value)?  deleteRequested,TResult Function( CategoryMessageConsumed value)?  messageConsumed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoryLoadRequested() when loadRequested != null:
return loadRequested(_that);case CategoryRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CategorySearchChanged() when searchChanged != null:
return searchChanged(_that);case CategoryCreateRequested() when createRequested != null:
return createRequested(_that);case CategoryUpdateRequested() when updateRequested != null:
return updateRequested(_that);case CategoryStatusChanged() when statusChanged != null:
return statusChanged(_that);case CategoryDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case CategoryMessageConsumed() when messageConsumed != null:
return messageConsumed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoryLoadRequested value)  loadRequested,required TResult Function( CategoryRefreshRequested value)  refreshRequested,required TResult Function( CategorySearchChanged value)  searchChanged,required TResult Function( CategoryCreateRequested value)  createRequested,required TResult Function( CategoryUpdateRequested value)  updateRequested,required TResult Function( CategoryStatusChanged value)  statusChanged,required TResult Function( CategoryDeleteRequested value)  deleteRequested,required TResult Function( CategoryMessageConsumed value)  messageConsumed,}){
final _that = this;
switch (_that) {
case CategoryLoadRequested():
return loadRequested(_that);case CategoryRefreshRequested():
return refreshRequested(_that);case CategorySearchChanged():
return searchChanged(_that);case CategoryCreateRequested():
return createRequested(_that);case CategoryUpdateRequested():
return updateRequested(_that);case CategoryStatusChanged():
return statusChanged(_that);case CategoryDeleteRequested():
return deleteRequested(_that);case CategoryMessageConsumed():
return messageConsumed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoryLoadRequested value)?  loadRequested,TResult? Function( CategoryRefreshRequested value)?  refreshRequested,TResult? Function( CategorySearchChanged value)?  searchChanged,TResult? Function( CategoryCreateRequested value)?  createRequested,TResult? Function( CategoryUpdateRequested value)?  updateRequested,TResult? Function( CategoryStatusChanged value)?  statusChanged,TResult? Function( CategoryDeleteRequested value)?  deleteRequested,TResult? Function( CategoryMessageConsumed value)?  messageConsumed,}){
final _that = this;
switch (_that) {
case CategoryLoadRequested() when loadRequested != null:
return loadRequested(_that);case CategoryRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CategorySearchChanged() when searchChanged != null:
return searchChanged(_that);case CategoryCreateRequested() when createRequested != null:
return createRequested(_that);case CategoryUpdateRequested() when updateRequested != null:
return updateRequested(_that);case CategoryStatusChanged() when statusChanged != null:
return statusChanged(_that);case CategoryDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case CategoryMessageConsumed() when messageConsumed != null:
return messageConsumed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  refreshRequested,TResult Function( String query)?  searchChanged,TResult Function( String name,  int sortOrder)?  createRequested,TResult Function( int id,  String name,  int sortOrder)?  updateRequested,TResult Function( int id,  bool isActive)?  statusChanged,TResult Function( int id)?  deleteRequested,TResult Function()?  messageConsumed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoryLoadRequested() when loadRequested != null:
return loadRequested();case CategoryRefreshRequested() when refreshRequested != null:
return refreshRequested();case CategorySearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CategoryCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.sortOrder);case CategoryUpdateRequested() when updateRequested != null:
return updateRequested(_that.id,_that.name,_that.sortOrder);case CategoryStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.isActive);case CategoryDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case CategoryMessageConsumed() when messageConsumed != null:
return messageConsumed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  refreshRequested,required TResult Function( String query)  searchChanged,required TResult Function( String name,  int sortOrder)  createRequested,required TResult Function( int id,  String name,  int sortOrder)  updateRequested,required TResult Function( int id,  bool isActive)  statusChanged,required TResult Function( int id)  deleteRequested,required TResult Function()  messageConsumed,}) {final _that = this;
switch (_that) {
case CategoryLoadRequested():
return loadRequested();case CategoryRefreshRequested():
return refreshRequested();case CategorySearchChanged():
return searchChanged(_that.query);case CategoryCreateRequested():
return createRequested(_that.name,_that.sortOrder);case CategoryUpdateRequested():
return updateRequested(_that.id,_that.name,_that.sortOrder);case CategoryStatusChanged():
return statusChanged(_that.id,_that.isActive);case CategoryDeleteRequested():
return deleteRequested(_that.id);case CategoryMessageConsumed():
return messageConsumed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  refreshRequested,TResult? Function( String query)?  searchChanged,TResult? Function( String name,  int sortOrder)?  createRequested,TResult? Function( int id,  String name,  int sortOrder)?  updateRequested,TResult? Function( int id,  bool isActive)?  statusChanged,TResult? Function( int id)?  deleteRequested,TResult? Function()?  messageConsumed,}) {final _that = this;
switch (_that) {
case CategoryLoadRequested() when loadRequested != null:
return loadRequested();case CategoryRefreshRequested() when refreshRequested != null:
return refreshRequested();case CategorySearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CategoryCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.sortOrder);case CategoryUpdateRequested() when updateRequested != null:
return updateRequested(_that.id,_that.name,_that.sortOrder);case CategoryStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.isActive);case CategoryDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case CategoryMessageConsumed() when messageConsumed != null:
return messageConsumed();case _:
  return null;

}
}

}

/// @nodoc


class CategoryLoadRequested implements CategoryEvent {
  const CategoryLoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryEvent.loadRequested()';
}


}




/// @nodoc


class CategoryRefreshRequested implements CategoryEvent {
  const CategoryRefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryEvent.refreshRequested()';
}


}




/// @nodoc


class CategorySearchChanged implements CategoryEvent {
  const CategorySearchChanged(this.query);
  

 final  String query;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySearchChangedCopyWith<CategorySearchChanged> get copyWith => _$CategorySearchChangedCopyWithImpl<CategorySearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'CategoryEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $CategorySearchChangedCopyWith<$Res> implements $CategoryEventCopyWith<$Res> {
  factory $CategorySearchChangedCopyWith(CategorySearchChanged value, $Res Function(CategorySearchChanged) _then) = _$CategorySearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CategorySearchChangedCopyWithImpl<$Res>
    implements $CategorySearchChangedCopyWith<$Res> {
  _$CategorySearchChangedCopyWithImpl(this._self, this._then);

  final CategorySearchChanged _self;
  final $Res Function(CategorySearchChanged) _then;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CategorySearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CategoryCreateRequested implements CategoryEvent {
  const CategoryCreateRequested({required this.name, required this.sortOrder});
  

 final  String name;
 final  int sortOrder;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCreateRequestedCopyWith<CategoryCreateRequested> get copyWith => _$CategoryCreateRequestedCopyWithImpl<CategoryCreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryCreateRequested&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,name,sortOrder);

@override
String toString() {
  return 'CategoryEvent.createRequested(name: $name, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $CategoryCreateRequestedCopyWith<$Res> implements $CategoryEventCopyWith<$Res> {
  factory $CategoryCreateRequestedCopyWith(CategoryCreateRequested value, $Res Function(CategoryCreateRequested) _then) = _$CategoryCreateRequestedCopyWithImpl;
@useResult
$Res call({
 String name, int sortOrder
});




}
/// @nodoc
class _$CategoryCreateRequestedCopyWithImpl<$Res>
    implements $CategoryCreateRequestedCopyWith<$Res> {
  _$CategoryCreateRequestedCopyWithImpl(this._self, this._then);

  final CategoryCreateRequested _self;
  final $Res Function(CategoryCreateRequested) _then;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? sortOrder = null,}) {
  return _then(CategoryCreateRequested(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoryUpdateRequested implements CategoryEvent {
  const CategoryUpdateRequested({required this.id, required this.name, required this.sortOrder});
  

 final  int id;
 final  String name;
 final  int sortOrder;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryUpdateRequestedCopyWith<CategoryUpdateRequested> get copyWith => _$CategoryUpdateRequestedCopyWithImpl<CategoryUpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryUpdateRequested&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,sortOrder);

@override
String toString() {
  return 'CategoryEvent.updateRequested(id: $id, name: $name, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $CategoryUpdateRequestedCopyWith<$Res> implements $CategoryEventCopyWith<$Res> {
  factory $CategoryUpdateRequestedCopyWith(CategoryUpdateRequested value, $Res Function(CategoryUpdateRequested) _then) = _$CategoryUpdateRequestedCopyWithImpl;
@useResult
$Res call({
 int id, String name, int sortOrder
});




}
/// @nodoc
class _$CategoryUpdateRequestedCopyWithImpl<$Res>
    implements $CategoryUpdateRequestedCopyWith<$Res> {
  _$CategoryUpdateRequestedCopyWithImpl(this._self, this._then);

  final CategoryUpdateRequested _self;
  final $Res Function(CategoryUpdateRequested) _then;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sortOrder = null,}) {
  return _then(CategoryUpdateRequested(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoryStatusChanged implements CategoryEvent {
  const CategoryStatusChanged({required this.id, required this.isActive});
  

 final  int id;
 final  bool isActive;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryStatusChangedCopyWith<CategoryStatusChanged> get copyWith => _$CategoryStatusChangedCopyWithImpl<CategoryStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryStatusChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,id,isActive);

@override
String toString() {
  return 'CategoryEvent.statusChanged(id: $id, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $CategoryStatusChangedCopyWith<$Res> implements $CategoryEventCopyWith<$Res> {
  factory $CategoryStatusChangedCopyWith(CategoryStatusChanged value, $Res Function(CategoryStatusChanged) _then) = _$CategoryStatusChangedCopyWithImpl;
@useResult
$Res call({
 int id, bool isActive
});




}
/// @nodoc
class _$CategoryStatusChangedCopyWithImpl<$Res>
    implements $CategoryStatusChangedCopyWith<$Res> {
  _$CategoryStatusChangedCopyWithImpl(this._self, this._then);

  final CategoryStatusChanged _self;
  final $Res Function(CategoryStatusChanged) _then;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isActive = null,}) {
  return _then(CategoryStatusChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CategoryDeleteRequested implements CategoryEvent {
  const CategoryDeleteRequested(this.id);
  

 final  int id;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDeleteRequestedCopyWith<CategoryDeleteRequested> get copyWith => _$CategoryDeleteRequestedCopyWithImpl<CategoryDeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDeleteRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'CategoryEvent.deleteRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $CategoryDeleteRequestedCopyWith<$Res> implements $CategoryEventCopyWith<$Res> {
  factory $CategoryDeleteRequestedCopyWith(CategoryDeleteRequested value, $Res Function(CategoryDeleteRequested) _then) = _$CategoryDeleteRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$CategoryDeleteRequestedCopyWithImpl<$Res>
    implements $CategoryDeleteRequestedCopyWith<$Res> {
  _$CategoryDeleteRequestedCopyWithImpl(this._self, this._then);

  final CategoryDeleteRequested _self;
  final $Res Function(CategoryDeleteRequested) _then;

/// Create a copy of CategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(CategoryDeleteRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoryMessageConsumed implements CategoryEvent {
  const CategoryMessageConsumed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMessageConsumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryEvent.messageConsumed()';
}


}




// dart format on
