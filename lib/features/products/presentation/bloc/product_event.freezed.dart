// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductEvent()';
}


}

/// @nodoc
class $ProductEventCopyWith<$Res>  {
$ProductEventCopyWith(ProductEvent _, $Res Function(ProductEvent) __);
}


/// Adds pattern-matching-related methods to [ProductEvent].
extension ProductEventPatterns on ProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductLoadRequested value)?  loadRequested,TResult Function( ProductSearchChanged value)?  searchChanged,TResult Function( ProductCategoryChanged value)?  categoryChanged,TResult Function( ProductCreateRequested value)?  createRequested,TResult Function( ProductUpdateRequested value)?  updateRequested,TResult Function( ProductStatusChanged value)?  statusChanged,TResult Function( ProductAvailabilityChanged value)?  availabilityChanged,TResult Function( ProductDeleteRequested value)?  deleteRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductLoadRequested() when loadRequested != null:
return loadRequested(_that);case ProductSearchChanged() when searchChanged != null:
return searchChanged(_that);case ProductCategoryChanged() when categoryChanged != null:
return categoryChanged(_that);case ProductCreateRequested() when createRequested != null:
return createRequested(_that);case ProductUpdateRequested() when updateRequested != null:
return updateRequested(_that);case ProductStatusChanged() when statusChanged != null:
return statusChanged(_that);case ProductAvailabilityChanged() when availabilityChanged != null:
return availabilityChanged(_that);case ProductDeleteRequested() when deleteRequested != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductLoadRequested value)  loadRequested,required TResult Function( ProductSearchChanged value)  searchChanged,required TResult Function( ProductCategoryChanged value)  categoryChanged,required TResult Function( ProductCreateRequested value)  createRequested,required TResult Function( ProductUpdateRequested value)  updateRequested,required TResult Function( ProductStatusChanged value)  statusChanged,required TResult Function( ProductAvailabilityChanged value)  availabilityChanged,required TResult Function( ProductDeleteRequested value)  deleteRequested,}){
final _that = this;
switch (_that) {
case ProductLoadRequested():
return loadRequested(_that);case ProductSearchChanged():
return searchChanged(_that);case ProductCategoryChanged():
return categoryChanged(_that);case ProductCreateRequested():
return createRequested(_that);case ProductUpdateRequested():
return updateRequested(_that);case ProductStatusChanged():
return statusChanged(_that);case ProductAvailabilityChanged():
return availabilityChanged(_that);case ProductDeleteRequested():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductLoadRequested value)?  loadRequested,TResult? Function( ProductSearchChanged value)?  searchChanged,TResult? Function( ProductCategoryChanged value)?  categoryChanged,TResult? Function( ProductCreateRequested value)?  createRequested,TResult? Function( ProductUpdateRequested value)?  updateRequested,TResult? Function( ProductStatusChanged value)?  statusChanged,TResult? Function( ProductAvailabilityChanged value)?  availabilityChanged,TResult? Function( ProductDeleteRequested value)?  deleteRequested,}){
final _that = this;
switch (_that) {
case ProductLoadRequested() when loadRequested != null:
return loadRequested(_that);case ProductSearchChanged() when searchChanged != null:
return searchChanged(_that);case ProductCategoryChanged() when categoryChanged != null:
return categoryChanged(_that);case ProductCreateRequested() when createRequested != null:
return createRequested(_that);case ProductUpdateRequested() when updateRequested != null:
return updateRequested(_that);case ProductStatusChanged() when statusChanged != null:
return statusChanged(_that);case ProductAvailabilityChanged() when availabilityChanged != null:
return availabilityChanged(_that);case ProductDeleteRequested() when deleteRequested != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function( String query)?  searchChanged,TResult Function( int? categoryId)?  categoryChanged,TResult Function( String name,  int categoryId,  int priceMilli,  String? imagePath,  String? barcode,  String? description,  int sortOrder)?  createRequested,TResult Function( Product product)?  updateRequested,TResult Function( int id,  bool value)?  statusChanged,TResult Function( int id,  bool value)?  availabilityChanged,TResult Function( int id)?  deleteRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductLoadRequested() when loadRequested != null:
return loadRequested();case ProductSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case ProductCategoryChanged() when categoryChanged != null:
return categoryChanged(_that.categoryId);case ProductCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.categoryId,_that.priceMilli,_that.imagePath,_that.barcode,_that.description,_that.sortOrder);case ProductUpdateRequested() when updateRequested != null:
return updateRequested(_that.product);case ProductStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.value);case ProductAvailabilityChanged() when availabilityChanged != null:
return availabilityChanged(_that.id,_that.value);case ProductDeleteRequested() when deleteRequested != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function( String query)  searchChanged,required TResult Function( int? categoryId)  categoryChanged,required TResult Function( String name,  int categoryId,  int priceMilli,  String? imagePath,  String? barcode,  String? description,  int sortOrder)  createRequested,required TResult Function( Product product)  updateRequested,required TResult Function( int id,  bool value)  statusChanged,required TResult Function( int id,  bool value)  availabilityChanged,required TResult Function( int id)  deleteRequested,}) {final _that = this;
switch (_that) {
case ProductLoadRequested():
return loadRequested();case ProductSearchChanged():
return searchChanged(_that.query);case ProductCategoryChanged():
return categoryChanged(_that.categoryId);case ProductCreateRequested():
return createRequested(_that.name,_that.categoryId,_that.priceMilli,_that.imagePath,_that.barcode,_that.description,_that.sortOrder);case ProductUpdateRequested():
return updateRequested(_that.product);case ProductStatusChanged():
return statusChanged(_that.id,_that.value);case ProductAvailabilityChanged():
return availabilityChanged(_that.id,_that.value);case ProductDeleteRequested():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function( String query)?  searchChanged,TResult? Function( int? categoryId)?  categoryChanged,TResult? Function( String name,  int categoryId,  int priceMilli,  String? imagePath,  String? barcode,  String? description,  int sortOrder)?  createRequested,TResult? Function( Product product)?  updateRequested,TResult? Function( int id,  bool value)?  statusChanged,TResult? Function( int id,  bool value)?  availabilityChanged,TResult? Function( int id)?  deleteRequested,}) {final _that = this;
switch (_that) {
case ProductLoadRequested() when loadRequested != null:
return loadRequested();case ProductSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case ProductCategoryChanged() when categoryChanged != null:
return categoryChanged(_that.categoryId);case ProductCreateRequested() when createRequested != null:
return createRequested(_that.name,_that.categoryId,_that.priceMilli,_that.imagePath,_that.barcode,_that.description,_that.sortOrder);case ProductUpdateRequested() when updateRequested != null:
return updateRequested(_that.product);case ProductStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.value);case ProductAvailabilityChanged() when availabilityChanged != null:
return availabilityChanged(_that.id,_that.value);case ProductDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class ProductLoadRequested implements ProductEvent {
  const ProductLoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductEvent.loadRequested()';
}


}




/// @nodoc


class ProductSearchChanged implements ProductEvent {
  const ProductSearchChanged(this.query);
  

 final  String query;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSearchChangedCopyWith<ProductSearchChanged> get copyWith => _$ProductSearchChangedCopyWithImpl<ProductSearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'ProductEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $ProductSearchChangedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductSearchChangedCopyWith(ProductSearchChanged value, $Res Function(ProductSearchChanged) _then) = _$ProductSearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$ProductSearchChangedCopyWithImpl<$Res>
    implements $ProductSearchChangedCopyWith<$Res> {
  _$ProductSearchChangedCopyWithImpl(this._self, this._then);

  final ProductSearchChanged _self;
  final $Res Function(ProductSearchChanged) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(ProductSearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProductCategoryChanged implements ProductEvent {
  const ProductCategoryChanged(this.categoryId);
  

 final  int? categoryId;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCategoryChangedCopyWith<ProductCategoryChanged> get copyWith => _$ProductCategoryChangedCopyWithImpl<ProductCategoryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCategoryChanged&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId);

@override
String toString() {
  return 'ProductEvent.categoryChanged(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $ProductCategoryChangedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductCategoryChangedCopyWith(ProductCategoryChanged value, $Res Function(ProductCategoryChanged) _then) = _$ProductCategoryChangedCopyWithImpl;
@useResult
$Res call({
 int? categoryId
});




}
/// @nodoc
class _$ProductCategoryChangedCopyWithImpl<$Res>
    implements $ProductCategoryChangedCopyWith<$Res> {
  _$ProductCategoryChangedCopyWithImpl(this._self, this._then);

  final ProductCategoryChanged _self;
  final $Res Function(ProductCategoryChanged) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,}) {
  return _then(ProductCategoryChanged(
freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class ProductCreateRequested implements ProductEvent {
  const ProductCreateRequested({required this.name, required this.categoryId, required this.priceMilli, this.imagePath, this.barcode, this.description, this.sortOrder = 0});
  

 final  String name;
 final  int categoryId;
 final  int priceMilli;
 final  String? imagePath;
 final  String? barcode;
 final  String? description;
@JsonKey() final  int sortOrder;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCreateRequestedCopyWith<ProductCreateRequested> get copyWith => _$ProductCreateRequestedCopyWithImpl<ProductCreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCreateRequested&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.priceMilli, priceMilli) || other.priceMilli == priceMilli)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.description, description) || other.description == description)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,name,categoryId,priceMilli,imagePath,barcode,description,sortOrder);

@override
String toString() {
  return 'ProductEvent.createRequested(name: $name, categoryId: $categoryId, priceMilli: $priceMilli, imagePath: $imagePath, barcode: $barcode, description: $description, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $ProductCreateRequestedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductCreateRequestedCopyWith(ProductCreateRequested value, $Res Function(ProductCreateRequested) _then) = _$ProductCreateRequestedCopyWithImpl;
@useResult
$Res call({
 String name, int categoryId, int priceMilli, String? imagePath, String? barcode, String? description, int sortOrder
});




}
/// @nodoc
class _$ProductCreateRequestedCopyWithImpl<$Res>
    implements $ProductCreateRequestedCopyWith<$Res> {
  _$ProductCreateRequestedCopyWithImpl(this._self, this._then);

  final ProductCreateRequested _self;
  final $Res Function(ProductCreateRequested) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? categoryId = null,Object? priceMilli = null,Object? imagePath = freezed,Object? barcode = freezed,Object? description = freezed,Object? sortOrder = null,}) {
  return _then(ProductCreateRequested(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,priceMilli: null == priceMilli ? _self.priceMilli : priceMilli // ignore: cast_nullable_to_non_nullable
as int,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ProductUpdateRequested implements ProductEvent {
  const ProductUpdateRequested(this.product);
  

 final  Product product;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductUpdateRequestedCopyWith<ProductUpdateRequested> get copyWith => _$ProductUpdateRequestedCopyWithImpl<ProductUpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductUpdateRequested&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'ProductEvent.updateRequested(product: $product)';
}


}

/// @nodoc
abstract mixin class $ProductUpdateRequestedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductUpdateRequestedCopyWith(ProductUpdateRequested value, $Res Function(ProductUpdateRequested) _then) = _$ProductUpdateRequestedCopyWithImpl;
@useResult
$Res call({
 Product product
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$ProductUpdateRequestedCopyWithImpl<$Res>
    implements $ProductUpdateRequestedCopyWith<$Res> {
  _$ProductUpdateRequestedCopyWithImpl(this._self, this._then);

  final ProductUpdateRequested _self;
  final $Res Function(ProductUpdateRequested) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(ProductUpdateRequested(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc


class ProductStatusChanged implements ProductEvent {
  const ProductStatusChanged(this.id, this.value);
  

 final  int id;
 final  bool value;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductStatusChangedCopyWith<ProductStatusChanged> get copyWith => _$ProductStatusChangedCopyWithImpl<ProductStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductStatusChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,id,value);

@override
String toString() {
  return 'ProductEvent.statusChanged(id: $id, value: $value)';
}


}

/// @nodoc
abstract mixin class $ProductStatusChangedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductStatusChangedCopyWith(ProductStatusChanged value, $Res Function(ProductStatusChanged) _then) = _$ProductStatusChangedCopyWithImpl;
@useResult
$Res call({
 int id, bool value
});




}
/// @nodoc
class _$ProductStatusChangedCopyWithImpl<$Res>
    implements $ProductStatusChangedCopyWith<$Res> {
  _$ProductStatusChangedCopyWithImpl(this._self, this._then);

  final ProductStatusChanged _self;
  final $Res Function(ProductStatusChanged) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? value = null,}) {
  return _then(ProductStatusChanged(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductAvailabilityChanged implements ProductEvent {
  const ProductAvailabilityChanged(this.id, this.value);
  

 final  int id;
 final  bool value;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAvailabilityChangedCopyWith<ProductAvailabilityChanged> get copyWith => _$ProductAvailabilityChangedCopyWithImpl<ProductAvailabilityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAvailabilityChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,id,value);

@override
String toString() {
  return 'ProductEvent.availabilityChanged(id: $id, value: $value)';
}


}

/// @nodoc
abstract mixin class $ProductAvailabilityChangedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductAvailabilityChangedCopyWith(ProductAvailabilityChanged value, $Res Function(ProductAvailabilityChanged) _then) = _$ProductAvailabilityChangedCopyWithImpl;
@useResult
$Res call({
 int id, bool value
});




}
/// @nodoc
class _$ProductAvailabilityChangedCopyWithImpl<$Res>
    implements $ProductAvailabilityChangedCopyWith<$Res> {
  _$ProductAvailabilityChangedCopyWithImpl(this._self, this._then);

  final ProductAvailabilityChanged _self;
  final $Res Function(ProductAvailabilityChanged) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? value = null,}) {
  return _then(ProductAvailabilityChanged(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductDeleteRequested implements ProductEvent {
  const ProductDeleteRequested(this.id);
  

 final  int id;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDeleteRequestedCopyWith<ProductDeleteRequested> get copyWith => _$ProductDeleteRequestedCopyWithImpl<ProductDeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDeleteRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProductEvent.deleteRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $ProductDeleteRequestedCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $ProductDeleteRequestedCopyWith(ProductDeleteRequested value, $Res Function(ProductDeleteRequested) _then) = _$ProductDeleteRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$ProductDeleteRequestedCopyWithImpl<$Res>
    implements $ProductDeleteRequestedCopyWith<$Res> {
  _$ProductDeleteRequestedCopyWithImpl(this._self, this._then);

  final ProductDeleteRequested _self;
  final $Res Function(ProductDeleteRequested) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ProductDeleteRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
