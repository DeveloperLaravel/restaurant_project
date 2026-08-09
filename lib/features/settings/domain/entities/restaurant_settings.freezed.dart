// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RestaurantSettings {

 int get id; String get restaurantName; String? get phone; String? get address; String? get taxNumber; String? get receiptFooter; String get currencySymbol; int get defaultTaxPercent; bool get printAfterSale; bool get showRestaurantPhoneOnReceipt; bool get showRestaurantAddressOnReceipt; PrinterPaperWidth get paperWidth; String? get printerName; String? get printerAddress; bool get printerAutoConnect; bool get requireConfirmBeforeDelete; bool get enableSounds; DateTime get createdAt; DateTime? get updatedAt;
/// Create a copy of RestaurantSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantSettingsCopyWith<RestaurantSettings> get copyWith => _$RestaurantSettingsCopyWithImpl<RestaurantSettings>(this as RestaurantSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantSettings&&(identical(other.id, id) || other.id == id)&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.taxNumber, taxNumber) || other.taxNumber == taxNumber)&&(identical(other.receiptFooter, receiptFooter) || other.receiptFooter == receiptFooter)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.defaultTaxPercent, defaultTaxPercent) || other.defaultTaxPercent == defaultTaxPercent)&&(identical(other.printAfterSale, printAfterSale) || other.printAfterSale == printAfterSale)&&(identical(other.showRestaurantPhoneOnReceipt, showRestaurantPhoneOnReceipt) || other.showRestaurantPhoneOnReceipt == showRestaurantPhoneOnReceipt)&&(identical(other.showRestaurantAddressOnReceipt, showRestaurantAddressOnReceipt) || other.showRestaurantAddressOnReceipt == showRestaurantAddressOnReceipt)&&(identical(other.paperWidth, paperWidth) || other.paperWidth == paperWidth)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.printerAddress, printerAddress) || other.printerAddress == printerAddress)&&(identical(other.printerAutoConnect, printerAutoConnect) || other.printerAutoConnect == printerAutoConnect)&&(identical(other.requireConfirmBeforeDelete, requireConfirmBeforeDelete) || other.requireConfirmBeforeDelete == requireConfirmBeforeDelete)&&(identical(other.enableSounds, enableSounds) || other.enableSounds == enableSounds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,restaurantName,phone,address,taxNumber,receiptFooter,currencySymbol,defaultTaxPercent,printAfterSale,showRestaurantPhoneOnReceipt,showRestaurantAddressOnReceipt,paperWidth,printerName,printerAddress,printerAutoConnect,requireConfirmBeforeDelete,enableSounds,createdAt,updatedAt]);

@override
String toString() {
  return 'RestaurantSettings(id: $id, restaurantName: $restaurantName, phone: $phone, address: $address, taxNumber: $taxNumber, receiptFooter: $receiptFooter, currencySymbol: $currencySymbol, defaultTaxPercent: $defaultTaxPercent, printAfterSale: $printAfterSale, showRestaurantPhoneOnReceipt: $showRestaurantPhoneOnReceipt, showRestaurantAddressOnReceipt: $showRestaurantAddressOnReceipt, paperWidth: $paperWidth, printerName: $printerName, printerAddress: $printerAddress, printerAutoConnect: $printerAutoConnect, requireConfirmBeforeDelete: $requireConfirmBeforeDelete, enableSounds: $enableSounds, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $RestaurantSettingsCopyWith<$Res>  {
  factory $RestaurantSettingsCopyWith(RestaurantSettings value, $Res Function(RestaurantSettings) _then) = _$RestaurantSettingsCopyWithImpl;
@useResult
$Res call({
 int id, String restaurantName, String? phone, String? address, String? taxNumber, String? receiptFooter, String currencySymbol, int defaultTaxPercent, bool printAfterSale, bool showRestaurantPhoneOnReceipt, bool showRestaurantAddressOnReceipt, PrinterPaperWidth paperWidth, String? printerName, String? printerAddress, bool printerAutoConnect, bool requireConfirmBeforeDelete, bool enableSounds, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$RestaurantSettingsCopyWithImpl<$Res>
    implements $RestaurantSettingsCopyWith<$Res> {
  _$RestaurantSettingsCopyWithImpl(this._self, this._then);

  final RestaurantSettings _self;
  final $Res Function(RestaurantSettings) _then;

/// Create a copy of RestaurantSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? restaurantName = null,Object? phone = freezed,Object? address = freezed,Object? taxNumber = freezed,Object? receiptFooter = freezed,Object? currencySymbol = null,Object? defaultTaxPercent = null,Object? printAfterSale = null,Object? showRestaurantPhoneOnReceipt = null,Object? showRestaurantAddressOnReceipt = null,Object? paperWidth = null,Object? printerName = freezed,Object? printerAddress = freezed,Object? printerAutoConnect = null,Object? requireConfirmBeforeDelete = null,Object? enableSounds = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,taxNumber: freezed == taxNumber ? _self.taxNumber : taxNumber // ignore: cast_nullable_to_non_nullable
as String?,receiptFooter: freezed == receiptFooter ? _self.receiptFooter : receiptFooter // ignore: cast_nullable_to_non_nullable
as String?,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,defaultTaxPercent: null == defaultTaxPercent ? _self.defaultTaxPercent : defaultTaxPercent // ignore: cast_nullable_to_non_nullable
as int,printAfterSale: null == printAfterSale ? _self.printAfterSale : printAfterSale // ignore: cast_nullable_to_non_nullable
as bool,showRestaurantPhoneOnReceipt: null == showRestaurantPhoneOnReceipt ? _self.showRestaurantPhoneOnReceipt : showRestaurantPhoneOnReceipt // ignore: cast_nullable_to_non_nullable
as bool,showRestaurantAddressOnReceipt: null == showRestaurantAddressOnReceipt ? _self.showRestaurantAddressOnReceipt : showRestaurantAddressOnReceipt // ignore: cast_nullable_to_non_nullable
as bool,paperWidth: null == paperWidth ? _self.paperWidth : paperWidth // ignore: cast_nullable_to_non_nullable
as PrinterPaperWidth,printerName: freezed == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String?,printerAddress: freezed == printerAddress ? _self.printerAddress : printerAddress // ignore: cast_nullable_to_non_nullable
as String?,printerAutoConnect: null == printerAutoConnect ? _self.printerAutoConnect : printerAutoConnect // ignore: cast_nullable_to_non_nullable
as bool,requireConfirmBeforeDelete: null == requireConfirmBeforeDelete ? _self.requireConfirmBeforeDelete : requireConfirmBeforeDelete // ignore: cast_nullable_to_non_nullable
as bool,enableSounds: null == enableSounds ? _self.enableSounds : enableSounds // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantSettings].
extension RestaurantSettingsPatterns on RestaurantSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantSettings value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantSettings value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String restaurantName,  String? phone,  String? address,  String? taxNumber,  String? receiptFooter,  String currencySymbol,  int defaultTaxPercent,  bool printAfterSale,  bool showRestaurantPhoneOnReceipt,  bool showRestaurantAddressOnReceipt,  PrinterPaperWidth paperWidth,  String? printerName,  String? printerAddress,  bool printerAutoConnect,  bool requireConfirmBeforeDelete,  bool enableSounds,  DateTime createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantSettings() when $default != null:
return $default(_that.id,_that.restaurantName,_that.phone,_that.address,_that.taxNumber,_that.receiptFooter,_that.currencySymbol,_that.defaultTaxPercent,_that.printAfterSale,_that.showRestaurantPhoneOnReceipt,_that.showRestaurantAddressOnReceipt,_that.paperWidth,_that.printerName,_that.printerAddress,_that.printerAutoConnect,_that.requireConfirmBeforeDelete,_that.enableSounds,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String restaurantName,  String? phone,  String? address,  String? taxNumber,  String? receiptFooter,  String currencySymbol,  int defaultTaxPercent,  bool printAfterSale,  bool showRestaurantPhoneOnReceipt,  bool showRestaurantAddressOnReceipt,  PrinterPaperWidth paperWidth,  String? printerName,  String? printerAddress,  bool printerAutoConnect,  bool requireConfirmBeforeDelete,  bool enableSounds,  DateTime createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _RestaurantSettings():
return $default(_that.id,_that.restaurantName,_that.phone,_that.address,_that.taxNumber,_that.receiptFooter,_that.currencySymbol,_that.defaultTaxPercent,_that.printAfterSale,_that.showRestaurantPhoneOnReceipt,_that.showRestaurantAddressOnReceipt,_that.paperWidth,_that.printerName,_that.printerAddress,_that.printerAutoConnect,_that.requireConfirmBeforeDelete,_that.enableSounds,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String restaurantName,  String? phone,  String? address,  String? taxNumber,  String? receiptFooter,  String currencySymbol,  int defaultTaxPercent,  bool printAfterSale,  bool showRestaurantPhoneOnReceipt,  bool showRestaurantAddressOnReceipt,  PrinterPaperWidth paperWidth,  String? printerName,  String? printerAddress,  bool printerAutoConnect,  bool requireConfirmBeforeDelete,  bool enableSounds,  DateTime createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantSettings() when $default != null:
return $default(_that.id,_that.restaurantName,_that.phone,_that.address,_that.taxNumber,_that.receiptFooter,_that.currencySymbol,_that.defaultTaxPercent,_that.printAfterSale,_that.showRestaurantPhoneOnReceipt,_that.showRestaurantAddressOnReceipt,_that.paperWidth,_that.printerName,_that.printerAddress,_that.printerAutoConnect,_that.requireConfirmBeforeDelete,_that.enableSounds,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _RestaurantSettings implements RestaurantSettings {
  const _RestaurantSettings({required this.id, this.restaurantName = 'المطعم', this.phone, this.address, this.taxNumber, this.receiptFooter, this.currencySymbol = 'د.ل', this.defaultTaxPercent = 0, this.printAfterSale = true, this.showRestaurantPhoneOnReceipt = true, this.showRestaurantAddressOnReceipt = true, this.paperWidth = PrinterPaperWidth.mm80, this.printerName, this.printerAddress, this.printerAutoConnect = false, this.requireConfirmBeforeDelete = false, this.enableSounds = true, required this.createdAt, this.updatedAt});
  

@override final  int id;
@override@JsonKey() final  String restaurantName;
@override final  String? phone;
@override final  String? address;
@override final  String? taxNumber;
@override final  String? receiptFooter;
@override@JsonKey() final  String currencySymbol;
@override@JsonKey() final  int defaultTaxPercent;
@override@JsonKey() final  bool printAfterSale;
@override@JsonKey() final  bool showRestaurantPhoneOnReceipt;
@override@JsonKey() final  bool showRestaurantAddressOnReceipt;
@override@JsonKey() final  PrinterPaperWidth paperWidth;
@override final  String? printerName;
@override final  String? printerAddress;
@override@JsonKey() final  bool printerAutoConnect;
@override@JsonKey() final  bool requireConfirmBeforeDelete;
@override@JsonKey() final  bool enableSounds;
@override final  DateTime createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of RestaurantSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantSettingsCopyWith<_RestaurantSettings> get copyWith => __$RestaurantSettingsCopyWithImpl<_RestaurantSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantSettings&&(identical(other.id, id) || other.id == id)&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.taxNumber, taxNumber) || other.taxNumber == taxNumber)&&(identical(other.receiptFooter, receiptFooter) || other.receiptFooter == receiptFooter)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.defaultTaxPercent, defaultTaxPercent) || other.defaultTaxPercent == defaultTaxPercent)&&(identical(other.printAfterSale, printAfterSale) || other.printAfterSale == printAfterSale)&&(identical(other.showRestaurantPhoneOnReceipt, showRestaurantPhoneOnReceipt) || other.showRestaurantPhoneOnReceipt == showRestaurantPhoneOnReceipt)&&(identical(other.showRestaurantAddressOnReceipt, showRestaurantAddressOnReceipt) || other.showRestaurantAddressOnReceipt == showRestaurantAddressOnReceipt)&&(identical(other.paperWidth, paperWidth) || other.paperWidth == paperWidth)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.printerAddress, printerAddress) || other.printerAddress == printerAddress)&&(identical(other.printerAutoConnect, printerAutoConnect) || other.printerAutoConnect == printerAutoConnect)&&(identical(other.requireConfirmBeforeDelete, requireConfirmBeforeDelete) || other.requireConfirmBeforeDelete == requireConfirmBeforeDelete)&&(identical(other.enableSounds, enableSounds) || other.enableSounds == enableSounds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,restaurantName,phone,address,taxNumber,receiptFooter,currencySymbol,defaultTaxPercent,printAfterSale,showRestaurantPhoneOnReceipt,showRestaurantAddressOnReceipt,paperWidth,printerName,printerAddress,printerAutoConnect,requireConfirmBeforeDelete,enableSounds,createdAt,updatedAt]);

@override
String toString() {
  return 'RestaurantSettings(id: $id, restaurantName: $restaurantName, phone: $phone, address: $address, taxNumber: $taxNumber, receiptFooter: $receiptFooter, currencySymbol: $currencySymbol, defaultTaxPercent: $defaultTaxPercent, printAfterSale: $printAfterSale, showRestaurantPhoneOnReceipt: $showRestaurantPhoneOnReceipt, showRestaurantAddressOnReceipt: $showRestaurantAddressOnReceipt, paperWidth: $paperWidth, printerName: $printerName, printerAddress: $printerAddress, printerAutoConnect: $printerAutoConnect, requireConfirmBeforeDelete: $requireConfirmBeforeDelete, enableSounds: $enableSounds, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$RestaurantSettingsCopyWith<$Res> implements $RestaurantSettingsCopyWith<$Res> {
  factory _$RestaurantSettingsCopyWith(_RestaurantSettings value, $Res Function(_RestaurantSettings) _then) = __$RestaurantSettingsCopyWithImpl;
@override @useResult
$Res call({
 int id, String restaurantName, String? phone, String? address, String? taxNumber, String? receiptFooter, String currencySymbol, int defaultTaxPercent, bool printAfterSale, bool showRestaurantPhoneOnReceipt, bool showRestaurantAddressOnReceipt, PrinterPaperWidth paperWidth, String? printerName, String? printerAddress, bool printerAutoConnect, bool requireConfirmBeforeDelete, bool enableSounds, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$RestaurantSettingsCopyWithImpl<$Res>
    implements _$RestaurantSettingsCopyWith<$Res> {
  __$RestaurantSettingsCopyWithImpl(this._self, this._then);

  final _RestaurantSettings _self;
  final $Res Function(_RestaurantSettings) _then;

/// Create a copy of RestaurantSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? restaurantName = null,Object? phone = freezed,Object? address = freezed,Object? taxNumber = freezed,Object? receiptFooter = freezed,Object? currencySymbol = null,Object? defaultTaxPercent = null,Object? printAfterSale = null,Object? showRestaurantPhoneOnReceipt = null,Object? showRestaurantAddressOnReceipt = null,Object? paperWidth = null,Object? printerName = freezed,Object? printerAddress = freezed,Object? printerAutoConnect = null,Object? requireConfirmBeforeDelete = null,Object? enableSounds = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_RestaurantSettings(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,taxNumber: freezed == taxNumber ? _self.taxNumber : taxNumber // ignore: cast_nullable_to_non_nullable
as String?,receiptFooter: freezed == receiptFooter ? _self.receiptFooter : receiptFooter // ignore: cast_nullable_to_non_nullable
as String?,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,defaultTaxPercent: null == defaultTaxPercent ? _self.defaultTaxPercent : defaultTaxPercent // ignore: cast_nullable_to_non_nullable
as int,printAfterSale: null == printAfterSale ? _self.printAfterSale : printAfterSale // ignore: cast_nullable_to_non_nullable
as bool,showRestaurantPhoneOnReceipt: null == showRestaurantPhoneOnReceipt ? _self.showRestaurantPhoneOnReceipt : showRestaurantPhoneOnReceipt // ignore: cast_nullable_to_non_nullable
as bool,showRestaurantAddressOnReceipt: null == showRestaurantAddressOnReceipt ? _self.showRestaurantAddressOnReceipt : showRestaurantAddressOnReceipt // ignore: cast_nullable_to_non_nullable
as bool,paperWidth: null == paperWidth ? _self.paperWidth : paperWidth // ignore: cast_nullable_to_non_nullable
as PrinterPaperWidth,printerName: freezed == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String?,printerAddress: freezed == printerAddress ? _self.printerAddress : printerAddress // ignore: cast_nullable_to_non_nullable
as String?,printerAutoConnect: null == printerAutoConnect ? _self.printerAutoConnect : printerAutoConnect // ignore: cast_nullable_to_non_nullable
as bool,requireConfirmBeforeDelete: null == requireConfirmBeforeDelete ? _self.requireConfirmBeforeDelete : requireConfirmBeforeDelete // ignore: cast_nullable_to_non_nullable
as bool,enableSounds: null == enableSounds ? _self.enableSounds : enableSounds // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
