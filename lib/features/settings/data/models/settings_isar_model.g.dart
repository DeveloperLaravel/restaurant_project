// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_isar_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetSettingsIsarModelCollection on Isar {
  IsarCollection<SettingsIsarModel> get settingsIsarModels => this.collection();
}

const SettingsIsarModelSchema = CollectionSchema(
  name: r'SettingsIsarModel',
  id: 8715387425811400240,
  properties: {
    r'address': PropertySchema(id: 0, name: r'address', type: IsarType.string),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currencySymbol': PropertySchema(
      id: 2,
      name: r'currencySymbol',
      type: IsarType.string,
    ),
    r'defaultTaxPercent': PropertySchema(
      id: 3,
      name: r'defaultTaxPercent',
      type: IsarType.long,
    ),
    r'enableSounds': PropertySchema(
      id: 4,
      name: r'enableSounds',
      type: IsarType.bool,
    ),
    r'paperWidth': PropertySchema(
      id: 5,
      name: r'paperWidth',
      type: IsarType.string,
    ),
    r'phone': PropertySchema(id: 6, name: r'phone', type: IsarType.string),
    r'printAfterSale': PropertySchema(
      id: 7,
      name: r'printAfterSale',
      type: IsarType.bool,
    ),
    r'printerAddress': PropertySchema(
      id: 8,
      name: r'printerAddress',
      type: IsarType.string,
    ),
    r'printerAutoConnect': PropertySchema(
      id: 9,
      name: r'printerAutoConnect',
      type: IsarType.bool,
    ),
    r'printerName': PropertySchema(
      id: 10,
      name: r'printerName',
      type: IsarType.string,
    ),
    r'receiptFooter': PropertySchema(
      id: 11,
      name: r'receiptFooter',
      type: IsarType.string,
    ),
    r'requireConfirmBeforeDelete': PropertySchema(
      id: 12,
      name: r'requireConfirmBeforeDelete',
      type: IsarType.bool,
    ),
    r'restaurantName': PropertySchema(
      id: 13,
      name: r'restaurantName',
      type: IsarType.string,
    ),
    r'showRestaurantAddressOnReceipt': PropertySchema(
      id: 14,
      name: r'showRestaurantAddressOnReceipt',
      type: IsarType.bool,
    ),
    r'showRestaurantPhoneOnReceipt': PropertySchema(
      id: 15,
      name: r'showRestaurantPhoneOnReceipt',
      type: IsarType.bool,
    ),
    r'taxNumber': PropertySchema(
      id: 16,
      name: r'taxNumber',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 17,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _settingsIsarModelEstimateSize,
  serialize: _settingsIsarModelSerialize,
  deserialize: _settingsIsarModelDeserialize,
  deserializeProp: _settingsIsarModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _settingsIsarModelGetId,
  getLinks: _settingsIsarModelGetLinks,
  attach: _settingsIsarModelAttach,
  version: '3.3.2',
);

int _settingsIsarModelEstimateSize(
  SettingsIsarModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.address;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.currencySymbol.length * 3;
  bytesCount += 3 + object.paperWidth.length * 3;
  {
    final value = object.phone;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.printerAddress;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.printerName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.receiptFooter;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.restaurantName.length * 3;
  {
    final value = object.taxNumber;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _settingsIsarModelSerialize(
  SettingsIsarModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.address);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.currencySymbol);
  writer.writeLong(offsets[3], object.defaultTaxPercent);
  writer.writeBool(offsets[4], object.enableSounds);
  writer.writeString(offsets[5], object.paperWidth);
  writer.writeString(offsets[6], object.phone);
  writer.writeBool(offsets[7], object.printAfterSale);
  writer.writeString(offsets[8], object.printerAddress);
  writer.writeBool(offsets[9], object.printerAutoConnect);
  writer.writeString(offsets[10], object.printerName);
  writer.writeString(offsets[11], object.receiptFooter);
  writer.writeBool(offsets[12], object.requireConfirmBeforeDelete);
  writer.writeString(offsets[13], object.restaurantName);
  writer.writeBool(offsets[14], object.showRestaurantAddressOnReceipt);
  writer.writeBool(offsets[15], object.showRestaurantPhoneOnReceipt);
  writer.writeString(offsets[16], object.taxNumber);
  writer.writeDateTime(offsets[17], object.updatedAt);
}

SettingsIsarModel _settingsIsarModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SettingsIsarModel();
  object.address = reader.readStringOrNull(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.currencySymbol = reader.readString(offsets[2]);
  object.defaultTaxPercent = reader.readLong(offsets[3]);
  object.enableSounds = reader.readBool(offsets[4]);
  object.id = id;
  object.paperWidth = reader.readString(offsets[5]);
  object.phone = reader.readStringOrNull(offsets[6]);
  object.printAfterSale = reader.readBool(offsets[7]);
  object.printerAddress = reader.readStringOrNull(offsets[8]);
  object.printerAutoConnect = reader.readBool(offsets[9]);
  object.printerName = reader.readStringOrNull(offsets[10]);
  object.receiptFooter = reader.readStringOrNull(offsets[11]);
  object.requireConfirmBeforeDelete = reader.readBool(offsets[12]);
  object.restaurantName = reader.readString(offsets[13]);
  object.showRestaurantAddressOnReceipt = reader.readBool(offsets[14]);
  object.showRestaurantPhoneOnReceipt = reader.readBool(offsets[15]);
  object.taxNumber = reader.readStringOrNull(offsets[16]);
  object.updatedAt = reader.readDateTimeOrNull(offsets[17]);
  return object;
}

P _settingsIsarModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readBool(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readBool(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readBool(offset)) as P;
    case 15:
      return (reader.readBool(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _settingsIsarModelGetId(SettingsIsarModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _settingsIsarModelGetLinks(
  SettingsIsarModel object,
) {
  return [];
}

void _settingsIsarModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  SettingsIsarModel object,
) {
  object.id = id;
}

extension SettingsIsarModelQueryWhereSort
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QWhere> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SettingsIsarModelQueryWhere
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QWhereClause> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension SettingsIsarModelQueryFilter
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QFilterCondition> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'address'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'address'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'address',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'address',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'address',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'address', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  addressIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'address', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currencySymbol',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'currencySymbol',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'currencySymbol',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currencySymbol', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  currencySymbolIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'currencySymbol', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  defaultTaxPercentEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'defaultTaxPercent', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  defaultTaxPercentGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'defaultTaxPercent',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  defaultTaxPercentLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'defaultTaxPercent',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  defaultTaxPercentBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'defaultTaxPercent',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  enableSoundsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'enableSounds', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'paperWidth',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'paperWidth',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'paperWidth',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'paperWidth', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  paperWidthIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'paperWidth', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'phone'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'phone'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'phone',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'phone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'phone',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'phone', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  phoneIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'phone', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printAfterSaleEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'printAfterSale', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'printerAddress'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'printerAddress'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'printerAddress',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'printerAddress',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'printerAddress',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'printerAddress', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAddressIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'printerAddress', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerAutoConnectEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'printerAutoConnect', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'printerName'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'printerName'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'printerName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'printerName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'printerName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'printerName', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  printerNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'printerName', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'receiptFooter'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'receiptFooter'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'receiptFooter',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'receiptFooter',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'receiptFooter',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'receiptFooter', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  receiptFooterIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'receiptFooter', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  requireConfirmBeforeDeleteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'requireConfirmBeforeDelete',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'restaurantName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'restaurantName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'restaurantName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'restaurantName', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  restaurantNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'restaurantName', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  showRestaurantAddressOnReceiptEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'showRestaurantAddressOnReceipt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  showRestaurantPhoneOnReceiptEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'showRestaurantPhoneOnReceipt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'taxNumber'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'taxNumber'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'taxNumber',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'taxNumber',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'taxNumber',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'taxNumber', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  taxNumberIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'taxNumber', value: ''),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'updatedAt'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'updatedAt'),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterFilterCondition>
  updatedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension SettingsIsarModelQueryObject
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QFilterCondition> {}

extension SettingsIsarModelQueryLinks
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QFilterCondition> {}

extension SettingsIsarModelQuerySortBy
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QSortBy> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'address', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'address', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByCurrencySymbol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencySymbol', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByCurrencySymbolDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencySymbol', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByDefaultTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultTaxPercent', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByDefaultTaxPercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultTaxPercent', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByEnableSounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableSounds', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByEnableSoundsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableSounds', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPaperWidth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paperWidth', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPaperWidthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paperWidth', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPhone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPhoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrintAfterSale() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printAfterSale', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrintAfterSaleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printAfterSale', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAddress', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAddress', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterAutoConnect() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAutoConnect', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterAutoConnectDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAutoConnect', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerName', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByPrinterNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerName', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByReceiptFooter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receiptFooter', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByReceiptFooterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receiptFooter', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByRequireConfirmBeforeDelete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requireConfirmBeforeDelete', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByRequireConfirmBeforeDeleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requireConfirmBeforeDelete', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByRestaurantName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'restaurantName', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByRestaurantNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'restaurantName', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByShowRestaurantAddressOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantAddressOnReceipt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByShowRestaurantAddressOnReceiptDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantAddressOnReceipt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByShowRestaurantPhoneOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantPhoneOnReceipt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByShowRestaurantPhoneOnReceiptDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantPhoneOnReceipt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByTaxNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxNumber', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByTaxNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxNumber', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SettingsIsarModelQuerySortThenBy
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QSortThenBy> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'address', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'address', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByCurrencySymbol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencySymbol', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByCurrencySymbolDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencySymbol', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByDefaultTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultTaxPercent', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByDefaultTaxPercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultTaxPercent', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByEnableSounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableSounds', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByEnableSoundsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableSounds', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPaperWidth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paperWidth', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPaperWidthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paperWidth', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPhone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPhoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrintAfterSale() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printAfterSale', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrintAfterSaleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printAfterSale', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAddress', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAddress', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterAutoConnect() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAutoConnect', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterAutoConnectDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerAutoConnect', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerName', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByPrinterNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'printerName', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByReceiptFooter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receiptFooter', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByReceiptFooterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receiptFooter', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByRequireConfirmBeforeDelete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requireConfirmBeforeDelete', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByRequireConfirmBeforeDeleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requireConfirmBeforeDelete', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByRestaurantName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'restaurantName', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByRestaurantNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'restaurantName', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByShowRestaurantAddressOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantAddressOnReceipt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByShowRestaurantAddressOnReceiptDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantAddressOnReceipt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByShowRestaurantPhoneOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantPhoneOnReceipt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByShowRestaurantPhoneOnReceiptDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'showRestaurantPhoneOnReceipt', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByTaxNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxNumber', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByTaxNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'taxNumber', Sort.desc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SettingsIsarModelQueryWhereDistinct
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct> {
  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByAddress({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'address', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByCurrencySymbol({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'currencySymbol',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByDefaultTaxPercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultTaxPercent');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByEnableSounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'enableSounds');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPaperWidth({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'paperWidth', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPhone({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'phone', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPrintAfterSale() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'printAfterSale');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPrinterAddress({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'printerAddress',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPrinterAutoConnect() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'printerAutoConnect');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByPrinterName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'printerName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByReceiptFooter({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'receiptFooter',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByRequireConfirmBeforeDelete() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requireConfirmBeforeDelete');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByRestaurantName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'restaurantName',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByShowRestaurantAddressOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'showRestaurantAddressOnReceipt');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByShowRestaurantPhoneOnReceipt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'showRestaurantPhoneOnReceipt');
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByTaxNumber({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'taxNumber', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SettingsIsarModel, SettingsIsarModel, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension SettingsIsarModelQueryProperty
    on QueryBuilder<SettingsIsarModel, SettingsIsarModel, QQueryProperty> {
  QueryBuilder<SettingsIsarModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations> addressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'address');
    });
  }

  QueryBuilder<SettingsIsarModel, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<SettingsIsarModel, String, QQueryOperations>
  currencySymbolProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currencySymbol');
    });
  }

  QueryBuilder<SettingsIsarModel, int, QQueryOperations>
  defaultTaxPercentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultTaxPercent');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  enableSoundsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'enableSounds');
    });
  }

  QueryBuilder<SettingsIsarModel, String, QQueryOperations>
  paperWidthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'paperWidth');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations> phoneProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'phone');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  printAfterSaleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'printAfterSale');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations>
  printerAddressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'printerAddress');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  printerAutoConnectProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'printerAutoConnect');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations>
  printerNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'printerName');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations>
  receiptFooterProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'receiptFooter');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  requireConfirmBeforeDeleteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requireConfirmBeforeDelete');
    });
  }

  QueryBuilder<SettingsIsarModel, String, QQueryOperations>
  restaurantNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'restaurantName');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  showRestaurantAddressOnReceiptProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'showRestaurantAddressOnReceipt');
    });
  }

  QueryBuilder<SettingsIsarModel, bool, QQueryOperations>
  showRestaurantPhoneOnReceiptProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'showRestaurantPhoneOnReceipt');
    });
  }

  QueryBuilder<SettingsIsarModel, String?, QQueryOperations>
  taxNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxNumber');
    });
  }

  QueryBuilder<SettingsIsarModel, DateTime?, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
