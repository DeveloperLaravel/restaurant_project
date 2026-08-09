// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent()';
}


}

/// @nodoc
class $SettingsEventCopyWith<$Res>  {
$SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadRequested value)?  loadRequested,TResult Function( _RestaurantNameChanged value)?  restaurantNameChanged,TResult Function( _PhoneChanged value)?  phoneChanged,TResult Function( _AddressChanged value)?  addressChanged,TResult Function( _TaxNumberChanged value)?  taxNumberChanged,TResult Function( _ReceiptFooterChanged value)?  receiptFooterChanged,TResult Function( _CurrencyChanged value)?  currencyChanged,TResult Function( _TaxPercentChanged value)?  taxPercentChanged,TResult Function( _PrintAfterSaleChanged value)?  printAfterSaleChanged,TResult Function( _ShowPhoneChanged value)?  showPhoneChanged,TResult Function( _ShowAddressChanged value)?  showAddressChanged,TResult Function( _PaperWidthChanged value)?  paperWidthChanged,TResult Function( _PrinterSelected value)?  printerSelected,TResult Function( _PrinterAutoConnectChanged value)?  printerAutoConnectChanged,TResult Function( _ConfirmDeleteChanged value)?  confirmDeleteChanged,TResult Function( _SoundsChanged value)?  soundsChanged,TResult Function( _SaveRequested value)?  saveRequested,TResult Function( _ResetRequested value)?  resetRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _RestaurantNameChanged() when restaurantNameChanged != null:
return restaurantNameChanged(_that);case _PhoneChanged() when phoneChanged != null:
return phoneChanged(_that);case _AddressChanged() when addressChanged != null:
return addressChanged(_that);case _TaxNumberChanged() when taxNumberChanged != null:
return taxNumberChanged(_that);case _ReceiptFooterChanged() when receiptFooterChanged != null:
return receiptFooterChanged(_that);case _CurrencyChanged() when currencyChanged != null:
return currencyChanged(_that);case _TaxPercentChanged() when taxPercentChanged != null:
return taxPercentChanged(_that);case _PrintAfterSaleChanged() when printAfterSaleChanged != null:
return printAfterSaleChanged(_that);case _ShowPhoneChanged() when showPhoneChanged != null:
return showPhoneChanged(_that);case _ShowAddressChanged() when showAddressChanged != null:
return showAddressChanged(_that);case _PaperWidthChanged() when paperWidthChanged != null:
return paperWidthChanged(_that);case _PrinterSelected() when printerSelected != null:
return printerSelected(_that);case _PrinterAutoConnectChanged() when printerAutoConnectChanged != null:
return printerAutoConnectChanged(_that);case _ConfirmDeleteChanged() when confirmDeleteChanged != null:
return confirmDeleteChanged(_that);case _SoundsChanged() when soundsChanged != null:
return soundsChanged(_that);case _SaveRequested() when saveRequested != null:
return saveRequested(_that);case _ResetRequested() when resetRequested != null:
return resetRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadRequested value)  loadRequested,required TResult Function( _RestaurantNameChanged value)  restaurantNameChanged,required TResult Function( _PhoneChanged value)  phoneChanged,required TResult Function( _AddressChanged value)  addressChanged,required TResult Function( _TaxNumberChanged value)  taxNumberChanged,required TResult Function( _ReceiptFooterChanged value)  receiptFooterChanged,required TResult Function( _CurrencyChanged value)  currencyChanged,required TResult Function( _TaxPercentChanged value)  taxPercentChanged,required TResult Function( _PrintAfterSaleChanged value)  printAfterSaleChanged,required TResult Function( _ShowPhoneChanged value)  showPhoneChanged,required TResult Function( _ShowAddressChanged value)  showAddressChanged,required TResult Function( _PaperWidthChanged value)  paperWidthChanged,required TResult Function( _PrinterSelected value)  printerSelected,required TResult Function( _PrinterAutoConnectChanged value)  printerAutoConnectChanged,required TResult Function( _ConfirmDeleteChanged value)  confirmDeleteChanged,required TResult Function( _SoundsChanged value)  soundsChanged,required TResult Function( _SaveRequested value)  saveRequested,required TResult Function( _ResetRequested value)  resetRequested,}){
final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested(_that);case _RestaurantNameChanged():
return restaurantNameChanged(_that);case _PhoneChanged():
return phoneChanged(_that);case _AddressChanged():
return addressChanged(_that);case _TaxNumberChanged():
return taxNumberChanged(_that);case _ReceiptFooterChanged():
return receiptFooterChanged(_that);case _CurrencyChanged():
return currencyChanged(_that);case _TaxPercentChanged():
return taxPercentChanged(_that);case _PrintAfterSaleChanged():
return printAfterSaleChanged(_that);case _ShowPhoneChanged():
return showPhoneChanged(_that);case _ShowAddressChanged():
return showAddressChanged(_that);case _PaperWidthChanged():
return paperWidthChanged(_that);case _PrinterSelected():
return printerSelected(_that);case _PrinterAutoConnectChanged():
return printerAutoConnectChanged(_that);case _ConfirmDeleteChanged():
return confirmDeleteChanged(_that);case _SoundsChanged():
return soundsChanged(_that);case _SaveRequested():
return saveRequested(_that);case _ResetRequested():
return resetRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadRequested value)?  loadRequested,TResult? Function( _RestaurantNameChanged value)?  restaurantNameChanged,TResult? Function( _PhoneChanged value)?  phoneChanged,TResult? Function( _AddressChanged value)?  addressChanged,TResult? Function( _TaxNumberChanged value)?  taxNumberChanged,TResult? Function( _ReceiptFooterChanged value)?  receiptFooterChanged,TResult? Function( _CurrencyChanged value)?  currencyChanged,TResult? Function( _TaxPercentChanged value)?  taxPercentChanged,TResult? Function( _PrintAfterSaleChanged value)?  printAfterSaleChanged,TResult? Function( _ShowPhoneChanged value)?  showPhoneChanged,TResult? Function( _ShowAddressChanged value)?  showAddressChanged,TResult? Function( _PaperWidthChanged value)?  paperWidthChanged,TResult? Function( _PrinterSelected value)?  printerSelected,TResult? Function( _PrinterAutoConnectChanged value)?  printerAutoConnectChanged,TResult? Function( _ConfirmDeleteChanged value)?  confirmDeleteChanged,TResult? Function( _SoundsChanged value)?  soundsChanged,TResult? Function( _SaveRequested value)?  saveRequested,TResult? Function( _ResetRequested value)?  resetRequested,}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _RestaurantNameChanged() when restaurantNameChanged != null:
return restaurantNameChanged(_that);case _PhoneChanged() when phoneChanged != null:
return phoneChanged(_that);case _AddressChanged() when addressChanged != null:
return addressChanged(_that);case _TaxNumberChanged() when taxNumberChanged != null:
return taxNumberChanged(_that);case _ReceiptFooterChanged() when receiptFooterChanged != null:
return receiptFooterChanged(_that);case _CurrencyChanged() when currencyChanged != null:
return currencyChanged(_that);case _TaxPercentChanged() when taxPercentChanged != null:
return taxPercentChanged(_that);case _PrintAfterSaleChanged() when printAfterSaleChanged != null:
return printAfterSaleChanged(_that);case _ShowPhoneChanged() when showPhoneChanged != null:
return showPhoneChanged(_that);case _ShowAddressChanged() when showAddressChanged != null:
return showAddressChanged(_that);case _PaperWidthChanged() when paperWidthChanged != null:
return paperWidthChanged(_that);case _PrinterSelected() when printerSelected != null:
return printerSelected(_that);case _PrinterAutoConnectChanged() when printerAutoConnectChanged != null:
return printerAutoConnectChanged(_that);case _ConfirmDeleteChanged() when confirmDeleteChanged != null:
return confirmDeleteChanged(_that);case _SoundsChanged() when soundsChanged != null:
return soundsChanged(_that);case _SaveRequested() when saveRequested != null:
return saveRequested(_that);case _ResetRequested() when resetRequested != null:
return resetRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function( String value)?  restaurantNameChanged,TResult Function( String value)?  phoneChanged,TResult Function( String value)?  addressChanged,TResult Function( String value)?  taxNumberChanged,TResult Function( String value)?  receiptFooterChanged,TResult Function( String value)?  currencyChanged,TResult Function( int value)?  taxPercentChanged,TResult Function( bool value)?  printAfterSaleChanged,TResult Function( bool value)?  showPhoneChanged,TResult Function( bool value)?  showAddressChanged,TResult Function( PrinterPaperWidth value)?  paperWidthChanged,TResult Function( String? name,  String? address)?  printerSelected,TResult Function( bool value)?  printerAutoConnectChanged,TResult Function( bool value)?  confirmDeleteChanged,TResult Function( bool value)?  soundsChanged,TResult Function()?  saveRequested,TResult Function()?  resetRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _RestaurantNameChanged() when restaurantNameChanged != null:
return restaurantNameChanged(_that.value);case _PhoneChanged() when phoneChanged != null:
return phoneChanged(_that.value);case _AddressChanged() when addressChanged != null:
return addressChanged(_that.value);case _TaxNumberChanged() when taxNumberChanged != null:
return taxNumberChanged(_that.value);case _ReceiptFooterChanged() when receiptFooterChanged != null:
return receiptFooterChanged(_that.value);case _CurrencyChanged() when currencyChanged != null:
return currencyChanged(_that.value);case _TaxPercentChanged() when taxPercentChanged != null:
return taxPercentChanged(_that.value);case _PrintAfterSaleChanged() when printAfterSaleChanged != null:
return printAfterSaleChanged(_that.value);case _ShowPhoneChanged() when showPhoneChanged != null:
return showPhoneChanged(_that.value);case _ShowAddressChanged() when showAddressChanged != null:
return showAddressChanged(_that.value);case _PaperWidthChanged() when paperWidthChanged != null:
return paperWidthChanged(_that.value);case _PrinterSelected() when printerSelected != null:
return printerSelected(_that.name,_that.address);case _PrinterAutoConnectChanged() when printerAutoConnectChanged != null:
return printerAutoConnectChanged(_that.value);case _ConfirmDeleteChanged() when confirmDeleteChanged != null:
return confirmDeleteChanged(_that.value);case _SoundsChanged() when soundsChanged != null:
return soundsChanged(_that.value);case _SaveRequested() when saveRequested != null:
return saveRequested();case _ResetRequested() when resetRequested != null:
return resetRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function( String value)  restaurantNameChanged,required TResult Function( String value)  phoneChanged,required TResult Function( String value)  addressChanged,required TResult Function( String value)  taxNumberChanged,required TResult Function( String value)  receiptFooterChanged,required TResult Function( String value)  currencyChanged,required TResult Function( int value)  taxPercentChanged,required TResult Function( bool value)  printAfterSaleChanged,required TResult Function( bool value)  showPhoneChanged,required TResult Function( bool value)  showAddressChanged,required TResult Function( PrinterPaperWidth value)  paperWidthChanged,required TResult Function( String? name,  String? address)  printerSelected,required TResult Function( bool value)  printerAutoConnectChanged,required TResult Function( bool value)  confirmDeleteChanged,required TResult Function( bool value)  soundsChanged,required TResult Function()  saveRequested,required TResult Function()  resetRequested,}) {final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested();case _RestaurantNameChanged():
return restaurantNameChanged(_that.value);case _PhoneChanged():
return phoneChanged(_that.value);case _AddressChanged():
return addressChanged(_that.value);case _TaxNumberChanged():
return taxNumberChanged(_that.value);case _ReceiptFooterChanged():
return receiptFooterChanged(_that.value);case _CurrencyChanged():
return currencyChanged(_that.value);case _TaxPercentChanged():
return taxPercentChanged(_that.value);case _PrintAfterSaleChanged():
return printAfterSaleChanged(_that.value);case _ShowPhoneChanged():
return showPhoneChanged(_that.value);case _ShowAddressChanged():
return showAddressChanged(_that.value);case _PaperWidthChanged():
return paperWidthChanged(_that.value);case _PrinterSelected():
return printerSelected(_that.name,_that.address);case _PrinterAutoConnectChanged():
return printerAutoConnectChanged(_that.value);case _ConfirmDeleteChanged():
return confirmDeleteChanged(_that.value);case _SoundsChanged():
return soundsChanged(_that.value);case _SaveRequested():
return saveRequested();case _ResetRequested():
return resetRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function( String value)?  restaurantNameChanged,TResult? Function( String value)?  phoneChanged,TResult? Function( String value)?  addressChanged,TResult? Function( String value)?  taxNumberChanged,TResult? Function( String value)?  receiptFooterChanged,TResult? Function( String value)?  currencyChanged,TResult? Function( int value)?  taxPercentChanged,TResult? Function( bool value)?  printAfterSaleChanged,TResult? Function( bool value)?  showPhoneChanged,TResult? Function( bool value)?  showAddressChanged,TResult? Function( PrinterPaperWidth value)?  paperWidthChanged,TResult? Function( String? name,  String? address)?  printerSelected,TResult? Function( bool value)?  printerAutoConnectChanged,TResult? Function( bool value)?  confirmDeleteChanged,TResult? Function( bool value)?  soundsChanged,TResult? Function()?  saveRequested,TResult? Function()?  resetRequested,}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _RestaurantNameChanged() when restaurantNameChanged != null:
return restaurantNameChanged(_that.value);case _PhoneChanged() when phoneChanged != null:
return phoneChanged(_that.value);case _AddressChanged() when addressChanged != null:
return addressChanged(_that.value);case _TaxNumberChanged() when taxNumberChanged != null:
return taxNumberChanged(_that.value);case _ReceiptFooterChanged() when receiptFooterChanged != null:
return receiptFooterChanged(_that.value);case _CurrencyChanged() when currencyChanged != null:
return currencyChanged(_that.value);case _TaxPercentChanged() when taxPercentChanged != null:
return taxPercentChanged(_that.value);case _PrintAfterSaleChanged() when printAfterSaleChanged != null:
return printAfterSaleChanged(_that.value);case _ShowPhoneChanged() when showPhoneChanged != null:
return showPhoneChanged(_that.value);case _ShowAddressChanged() when showAddressChanged != null:
return showAddressChanged(_that.value);case _PaperWidthChanged() when paperWidthChanged != null:
return paperWidthChanged(_that.value);case _PrinterSelected() when printerSelected != null:
return printerSelected(_that.name,_that.address);case _PrinterAutoConnectChanged() when printerAutoConnectChanged != null:
return printerAutoConnectChanged(_that.value);case _ConfirmDeleteChanged() when confirmDeleteChanged != null:
return confirmDeleteChanged(_that.value);case _SoundsChanged() when soundsChanged != null:
return soundsChanged(_that.value);case _SaveRequested() when saveRequested != null:
return saveRequested();case _ResetRequested() when resetRequested != null:
return resetRequested();case _:
  return null;

}
}

}

/// @nodoc


class _LoadRequested implements SettingsEvent {
  const _LoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.loadRequested()';
}


}




/// @nodoc


class _RestaurantNameChanged implements SettingsEvent {
  const _RestaurantNameChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantNameChangedCopyWith<_RestaurantNameChanged> get copyWith => __$RestaurantNameChangedCopyWithImpl<_RestaurantNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantNameChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.restaurantNameChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$RestaurantNameChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$RestaurantNameChangedCopyWith(_RestaurantNameChanged value, $Res Function(_RestaurantNameChanged) _then) = __$RestaurantNameChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$RestaurantNameChangedCopyWithImpl<$Res>
    implements _$RestaurantNameChangedCopyWith<$Res> {
  __$RestaurantNameChangedCopyWithImpl(this._self, this._then);

  final _RestaurantNameChanged _self;
  final $Res Function(_RestaurantNameChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_RestaurantNameChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PhoneChanged implements SettingsEvent {
  const _PhoneChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneChangedCopyWith<_PhoneChanged> get copyWith => __$PhoneChangedCopyWithImpl<_PhoneChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.phoneChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$PhoneChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$PhoneChangedCopyWith(_PhoneChanged value, $Res Function(_PhoneChanged) _then) = __$PhoneChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$PhoneChangedCopyWithImpl<$Res>
    implements _$PhoneChangedCopyWith<$Res> {
  __$PhoneChangedCopyWithImpl(this._self, this._then);

  final _PhoneChanged _self;
  final $Res Function(_PhoneChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_PhoneChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddressChanged implements SettingsEvent {
  const _AddressChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressChangedCopyWith<_AddressChanged> get copyWith => __$AddressChangedCopyWithImpl<_AddressChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.addressChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$AddressChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$AddressChangedCopyWith(_AddressChanged value, $Res Function(_AddressChanged) _then) = __$AddressChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$AddressChangedCopyWithImpl<$Res>
    implements _$AddressChangedCopyWith<$Res> {
  __$AddressChangedCopyWithImpl(this._self, this._then);

  final _AddressChanged _self;
  final $Res Function(_AddressChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_AddressChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TaxNumberChanged implements SettingsEvent {
  const _TaxNumberChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaxNumberChangedCopyWith<_TaxNumberChanged> get copyWith => __$TaxNumberChangedCopyWithImpl<_TaxNumberChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaxNumberChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.taxNumberChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$TaxNumberChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$TaxNumberChangedCopyWith(_TaxNumberChanged value, $Res Function(_TaxNumberChanged) _then) = __$TaxNumberChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$TaxNumberChangedCopyWithImpl<$Res>
    implements _$TaxNumberChangedCopyWith<$Res> {
  __$TaxNumberChangedCopyWithImpl(this._self, this._then);

  final _TaxNumberChanged _self;
  final $Res Function(_TaxNumberChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_TaxNumberChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReceiptFooterChanged implements SettingsEvent {
  const _ReceiptFooterChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptFooterChangedCopyWith<_ReceiptFooterChanged> get copyWith => __$ReceiptFooterChangedCopyWithImpl<_ReceiptFooterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptFooterChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.receiptFooterChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ReceiptFooterChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$ReceiptFooterChangedCopyWith(_ReceiptFooterChanged value, $Res Function(_ReceiptFooterChanged) _then) = __$ReceiptFooterChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$ReceiptFooterChangedCopyWithImpl<$Res>
    implements _$ReceiptFooterChangedCopyWith<$Res> {
  __$ReceiptFooterChangedCopyWithImpl(this._self, this._then);

  final _ReceiptFooterChanged _self;
  final $Res Function(_ReceiptFooterChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ReceiptFooterChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CurrencyChanged implements SettingsEvent {
  const _CurrencyChanged(this.value);
  

 final  String value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyChangedCopyWith<_CurrencyChanged> get copyWith => __$CurrencyChangedCopyWithImpl<_CurrencyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrencyChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.currencyChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$CurrencyChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$CurrencyChangedCopyWith(_CurrencyChanged value, $Res Function(_CurrencyChanged) _then) = __$CurrencyChangedCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$CurrencyChangedCopyWithImpl<$Res>
    implements _$CurrencyChangedCopyWith<$Res> {
  __$CurrencyChangedCopyWithImpl(this._self, this._then);

  final _CurrencyChanged _self;
  final $Res Function(_CurrencyChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_CurrencyChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TaxPercentChanged implements SettingsEvent {
  const _TaxPercentChanged(this.value);
  

 final  int value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaxPercentChangedCopyWith<_TaxPercentChanged> get copyWith => __$TaxPercentChangedCopyWithImpl<_TaxPercentChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaxPercentChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.taxPercentChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$TaxPercentChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$TaxPercentChangedCopyWith(_TaxPercentChanged value, $Res Function(_TaxPercentChanged) _then) = __$TaxPercentChangedCopyWithImpl;
@useResult
$Res call({
 int value
});




}
/// @nodoc
class __$TaxPercentChangedCopyWithImpl<$Res>
    implements _$TaxPercentChangedCopyWith<$Res> {
  __$TaxPercentChangedCopyWithImpl(this._self, this._then);

  final _TaxPercentChanged _self;
  final $Res Function(_TaxPercentChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_TaxPercentChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _PrintAfterSaleChanged implements SettingsEvent {
  const _PrintAfterSaleChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintAfterSaleChangedCopyWith<_PrintAfterSaleChanged> get copyWith => __$PrintAfterSaleChangedCopyWithImpl<_PrintAfterSaleChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintAfterSaleChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.printAfterSaleChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$PrintAfterSaleChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$PrintAfterSaleChangedCopyWith(_PrintAfterSaleChanged value, $Res Function(_PrintAfterSaleChanged) _then) = __$PrintAfterSaleChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$PrintAfterSaleChangedCopyWithImpl<$Res>
    implements _$PrintAfterSaleChangedCopyWith<$Res> {
  __$PrintAfterSaleChangedCopyWithImpl(this._self, this._then);

  final _PrintAfterSaleChanged _self;
  final $Res Function(_PrintAfterSaleChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_PrintAfterSaleChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ShowPhoneChanged implements SettingsEvent {
  const _ShowPhoneChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShowPhoneChangedCopyWith<_ShowPhoneChanged> get copyWith => __$ShowPhoneChangedCopyWithImpl<_ShowPhoneChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowPhoneChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.showPhoneChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ShowPhoneChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$ShowPhoneChangedCopyWith(_ShowPhoneChanged value, $Res Function(_ShowPhoneChanged) _then) = __$ShowPhoneChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$ShowPhoneChangedCopyWithImpl<$Res>
    implements _$ShowPhoneChangedCopyWith<$Res> {
  __$ShowPhoneChangedCopyWithImpl(this._self, this._then);

  final _ShowPhoneChanged _self;
  final $Res Function(_ShowPhoneChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ShowPhoneChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ShowAddressChanged implements SettingsEvent {
  const _ShowAddressChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShowAddressChangedCopyWith<_ShowAddressChanged> get copyWith => __$ShowAddressChangedCopyWithImpl<_ShowAddressChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowAddressChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.showAddressChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ShowAddressChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$ShowAddressChangedCopyWith(_ShowAddressChanged value, $Res Function(_ShowAddressChanged) _then) = __$ShowAddressChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$ShowAddressChangedCopyWithImpl<$Res>
    implements _$ShowAddressChangedCopyWith<$Res> {
  __$ShowAddressChangedCopyWithImpl(this._self, this._then);

  final _ShowAddressChanged _self;
  final $Res Function(_ShowAddressChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ShowAddressChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _PaperWidthChanged implements SettingsEvent {
  const _PaperWidthChanged(this.value);
  

 final  PrinterPaperWidth value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaperWidthChangedCopyWith<_PaperWidthChanged> get copyWith => __$PaperWidthChangedCopyWithImpl<_PaperWidthChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaperWidthChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.paperWidthChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$PaperWidthChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$PaperWidthChangedCopyWith(_PaperWidthChanged value, $Res Function(_PaperWidthChanged) _then) = __$PaperWidthChangedCopyWithImpl;
@useResult
$Res call({
 PrinterPaperWidth value
});




}
/// @nodoc
class __$PaperWidthChangedCopyWithImpl<$Res>
    implements _$PaperWidthChangedCopyWith<$Res> {
  __$PaperWidthChangedCopyWithImpl(this._self, this._then);

  final _PaperWidthChanged _self;
  final $Res Function(_PaperWidthChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_PaperWidthChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as PrinterPaperWidth,
  ));
}


}

/// @nodoc


class _PrinterSelected implements SettingsEvent {
  const _PrinterSelected({this.name, this.address});
  

 final  String? name;
 final  String? address;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterSelectedCopyWith<_PrinterSelected> get copyWith => __$PrinterSelectedCopyWithImpl<_PrinterSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterSelected&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,name,address);

@override
String toString() {
  return 'SettingsEvent.printerSelected(name: $name, address: $address)';
}


}

/// @nodoc
abstract mixin class _$PrinterSelectedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$PrinterSelectedCopyWith(_PrinterSelected value, $Res Function(_PrinterSelected) _then) = __$PrinterSelectedCopyWithImpl;
@useResult
$Res call({
 String? name, String? address
});




}
/// @nodoc
class __$PrinterSelectedCopyWithImpl<$Res>
    implements _$PrinterSelectedCopyWith<$Res> {
  __$PrinterSelectedCopyWithImpl(this._self, this._then);

  final _PrinterSelected _self;
  final $Res Function(_PrinterSelected) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? address = freezed,}) {
  return _then(_PrinterSelected(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _PrinterAutoConnectChanged implements SettingsEvent {
  const _PrinterAutoConnectChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterAutoConnectChangedCopyWith<_PrinterAutoConnectChanged> get copyWith => __$PrinterAutoConnectChangedCopyWithImpl<_PrinterAutoConnectChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterAutoConnectChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.printerAutoConnectChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$PrinterAutoConnectChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$PrinterAutoConnectChangedCopyWith(_PrinterAutoConnectChanged value, $Res Function(_PrinterAutoConnectChanged) _then) = __$PrinterAutoConnectChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$PrinterAutoConnectChangedCopyWithImpl<$Res>
    implements _$PrinterAutoConnectChangedCopyWith<$Res> {
  __$PrinterAutoConnectChangedCopyWithImpl(this._self, this._then);

  final _PrinterAutoConnectChanged _self;
  final $Res Function(_PrinterAutoConnectChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_PrinterAutoConnectChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ConfirmDeleteChanged implements SettingsEvent {
  const _ConfirmDeleteChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmDeleteChangedCopyWith<_ConfirmDeleteChanged> get copyWith => __$ConfirmDeleteChangedCopyWithImpl<_ConfirmDeleteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmDeleteChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.confirmDeleteChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ConfirmDeleteChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$ConfirmDeleteChangedCopyWith(_ConfirmDeleteChanged value, $Res Function(_ConfirmDeleteChanged) _then) = __$ConfirmDeleteChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$ConfirmDeleteChangedCopyWithImpl<$Res>
    implements _$ConfirmDeleteChangedCopyWith<$Res> {
  __$ConfirmDeleteChangedCopyWithImpl(this._self, this._then);

  final _ConfirmDeleteChanged _self;
  final $Res Function(_ConfirmDeleteChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ConfirmDeleteChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SoundsChanged implements SettingsEvent {
  const _SoundsChanged(this.value);
  

 final  bool value;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoundsChangedCopyWith<_SoundsChanged> get copyWith => __$SoundsChangedCopyWithImpl<_SoundsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoundsChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'SettingsEvent.soundsChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$SoundsChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$SoundsChangedCopyWith(_SoundsChanged value, $Res Function(_SoundsChanged) _then) = __$SoundsChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class __$SoundsChangedCopyWithImpl<$Res>
    implements _$SoundsChangedCopyWith<$Res> {
  __$SoundsChangedCopyWithImpl(this._self, this._then);

  final _SoundsChanged _self;
  final $Res Function(_SoundsChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_SoundsChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SaveRequested implements SettingsEvent {
  const _SaveRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.saveRequested()';
}


}




/// @nodoc


class _ResetRequested implements SettingsEvent {
  const _ResetRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.resetRequested()';
}


}




// dart format on
