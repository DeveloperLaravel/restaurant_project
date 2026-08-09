// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_sales_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductSalesReport {

 int get productId; String get productName; int get quantity; int get totalMilli;
/// Create a copy of ProductSalesReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSalesReportCopyWith<ProductSalesReport> get copyWith => _$ProductSalesReportCopyWithImpl<ProductSalesReport>(this as ProductSalesReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSalesReport&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli));
}


@override
int get hashCode => Object.hash(runtimeType,productId,productName,quantity,totalMilli);

@override
String toString() {
  return 'ProductSalesReport(productId: $productId, productName: $productName, quantity: $quantity, totalMilli: $totalMilli)';
}


}

/// @nodoc
abstract mixin class $ProductSalesReportCopyWith<$Res>  {
  factory $ProductSalesReportCopyWith(ProductSalesReport value, $Res Function(ProductSalesReport) _then) = _$ProductSalesReportCopyWithImpl;
@useResult
$Res call({
 int productId, String productName, int quantity, int totalMilli
});




}
/// @nodoc
class _$ProductSalesReportCopyWithImpl<$Res>
    implements $ProductSalesReportCopyWith<$Res> {
  _$ProductSalesReportCopyWithImpl(this._self, this._then);

  final ProductSalesReport _self;
  final $Res Function(ProductSalesReport) _then;

/// Create a copy of ProductSalesReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? productName = null,Object? quantity = null,Object? totalMilli = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSalesReport].
extension ProductSalesReportPatterns on ProductSalesReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSalesReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSalesReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSalesReport value)  $default,){
final _that = this;
switch (_that) {
case _ProductSalesReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSalesReport value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSalesReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String productName,  int quantity,  int totalMilli)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSalesReport() when $default != null:
return $default(_that.productId,_that.productName,_that.quantity,_that.totalMilli);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String productName,  int quantity,  int totalMilli)  $default,) {final _that = this;
switch (_that) {
case _ProductSalesReport():
return $default(_that.productId,_that.productName,_that.quantity,_that.totalMilli);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String productName,  int quantity,  int totalMilli)?  $default,) {final _that = this;
switch (_that) {
case _ProductSalesReport() when $default != null:
return $default(_that.productId,_that.productName,_that.quantity,_that.totalMilli);case _:
  return null;

}
}

}

/// @nodoc


class _ProductSalesReport implements ProductSalesReport {
  const _ProductSalesReport({required this.productId, required this.productName, this.quantity = 0, this.totalMilli = 0});
  

@override final  int productId;
@override final  String productName;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  int totalMilli;

/// Create a copy of ProductSalesReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSalesReportCopyWith<_ProductSalesReport> get copyWith => __$ProductSalesReportCopyWithImpl<_ProductSalesReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSalesReport&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli));
}


@override
int get hashCode => Object.hash(runtimeType,productId,productName,quantity,totalMilli);

@override
String toString() {
  return 'ProductSalesReport(productId: $productId, productName: $productName, quantity: $quantity, totalMilli: $totalMilli)';
}


}

/// @nodoc
abstract mixin class _$ProductSalesReportCopyWith<$Res> implements $ProductSalesReportCopyWith<$Res> {
  factory _$ProductSalesReportCopyWith(_ProductSalesReport value, $Res Function(_ProductSalesReport) _then) = __$ProductSalesReportCopyWithImpl;
@override @useResult
$Res call({
 int productId, String productName, int quantity, int totalMilli
});




}
/// @nodoc
class __$ProductSalesReportCopyWithImpl<$Res>
    implements _$ProductSalesReportCopyWith<$Res> {
  __$ProductSalesReportCopyWithImpl(this._self, this._then);

  final _ProductSalesReport _self;
  final $Res Function(_ProductSalesReport) _then;

/// Create a copy of ProductSalesReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? productName = null,Object? quantity = null,Object? totalMilli = null,}) {
  return _then(_ProductSalesReport(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
