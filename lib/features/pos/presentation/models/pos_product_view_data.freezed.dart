// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_product_view_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PosProductViewData {

 int get id; String get name; int get priceMilli; int? get categoryId; String? get categoryName; bool get isAvailable;
/// Create a copy of PosProductViewData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PosProductViewDataCopyWith<PosProductViewData> get copyWith => _$PosProductViewDataCopyWithImpl<PosProductViewData>(this as PosProductViewData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PosProductViewData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceMilli, priceMilli) || other.priceMilli == priceMilli)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,priceMilli,categoryId,categoryName,isAvailable);

@override
String toString() {
  return 'PosProductViewData(id: $id, name: $name, priceMilli: $priceMilli, categoryId: $categoryId, categoryName: $categoryName, isAvailable: $isAvailable)';
}


}

/// @nodoc
abstract mixin class $PosProductViewDataCopyWith<$Res>  {
  factory $PosProductViewDataCopyWith(PosProductViewData value, $Res Function(PosProductViewData) _then) = _$PosProductViewDataCopyWithImpl;
@useResult
$Res call({
 int id, String name, int priceMilli, int? categoryId, String? categoryName, bool isAvailable
});




}
/// @nodoc
class _$PosProductViewDataCopyWithImpl<$Res>
    implements $PosProductViewDataCopyWith<$Res> {
  _$PosProductViewDataCopyWithImpl(this._self, this._then);

  final PosProductViewData _self;
  final $Res Function(PosProductViewData) _then;

/// Create a copy of PosProductViewData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? priceMilli = null,Object? categoryId = freezed,Object? categoryName = freezed,Object? isAvailable = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceMilli: null == priceMilli ? _self.priceMilli : priceMilli // ignore: cast_nullable_to_non_nullable
as int,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PosProductViewData].
extension PosProductViewDataPatterns on PosProductViewData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PosProductViewData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PosProductViewData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PosProductViewData value)  $default,){
final _that = this;
switch (_that) {
case _PosProductViewData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PosProductViewData value)?  $default,){
final _that = this;
switch (_that) {
case _PosProductViewData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int priceMilli,  int? categoryId,  String? categoryName,  bool isAvailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PosProductViewData() when $default != null:
return $default(_that.id,_that.name,_that.priceMilli,_that.categoryId,_that.categoryName,_that.isAvailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int priceMilli,  int? categoryId,  String? categoryName,  bool isAvailable)  $default,) {final _that = this;
switch (_that) {
case _PosProductViewData():
return $default(_that.id,_that.name,_that.priceMilli,_that.categoryId,_that.categoryName,_that.isAvailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int priceMilli,  int? categoryId,  String? categoryName,  bool isAvailable)?  $default,) {final _that = this;
switch (_that) {
case _PosProductViewData() when $default != null:
return $default(_that.id,_that.name,_that.priceMilli,_that.categoryId,_that.categoryName,_that.isAvailable);case _:
  return null;

}
}

}

/// @nodoc


class _PosProductViewData implements PosProductViewData {
  const _PosProductViewData({required this.id, required this.name, required this.priceMilli, this.categoryId, this.categoryName, this.isAvailable = true});
  

@override final  int id;
@override final  String name;
@override final  int priceMilli;
@override final  int? categoryId;
@override final  String? categoryName;
@override@JsonKey() final  bool isAvailable;

/// Create a copy of PosProductViewData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PosProductViewDataCopyWith<_PosProductViewData> get copyWith => __$PosProductViewDataCopyWithImpl<_PosProductViewData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PosProductViewData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceMilli, priceMilli) || other.priceMilli == priceMilli)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,priceMilli,categoryId,categoryName,isAvailable);

@override
String toString() {
  return 'PosProductViewData(id: $id, name: $name, priceMilli: $priceMilli, categoryId: $categoryId, categoryName: $categoryName, isAvailable: $isAvailable)';
}


}

/// @nodoc
abstract mixin class _$PosProductViewDataCopyWith<$Res> implements $PosProductViewDataCopyWith<$Res> {
  factory _$PosProductViewDataCopyWith(_PosProductViewData value, $Res Function(_PosProductViewData) _then) = __$PosProductViewDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int priceMilli, int? categoryId, String? categoryName, bool isAvailable
});




}
/// @nodoc
class __$PosProductViewDataCopyWithImpl<$Res>
    implements _$PosProductViewDataCopyWith<$Res> {
  __$PosProductViewDataCopyWithImpl(this._self, this._then);

  final _PosProductViewData _self;
  final $Res Function(_PosProductViewData) _then;

/// Create a copy of PosProductViewData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? priceMilli = null,Object? categoryId = freezed,Object? categoryName = freezed,Object? isAvailable = null,}) {
  return _then(_PosProductViewData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceMilli: null == priceMilli ? _self.priceMilli : priceMilli // ignore: cast_nullable_to_non_nullable
as int,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
