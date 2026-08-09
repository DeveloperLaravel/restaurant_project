// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_isar_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetOrderItemIsarModelCollection on Isar {
  IsarCollection<OrderItemIsarModel> get orderItemIsarModels =>
      this.collection();
}

const OrderItemIsarModelSchema = CollectionSchema(
  name: r'OrderItemIsarModel',
  id: 2885637888318883231,
  properties: {
    r'additionsTotalMilli': PropertySchema(
      id: 0,
      name: r'additionsTotalMilli',
      type: IsarType.long,
    ),
    r'discountMilli': PropertySchema(
      id: 1,
      name: r'discountMilli',
      type: IsarType.long,
    ),
    r'notes': PropertySchema(id: 2, name: r'notes', type: IsarType.string),
    r'orderUuid': PropertySchema(
      id: 3,
      name: r'orderUuid',
      type: IsarType.string,
    ),
    r'productId': PropertySchema(
      id: 4,
      name: r'productId',
      type: IsarType.long,
    ),
    r'productName': PropertySchema(
      id: 5,
      name: r'productName',
      type: IsarType.string,
    ),
    r'quantity': PropertySchema(id: 6, name: r'quantity', type: IsarType.long),
    r'totalMilli': PropertySchema(
      id: 7,
      name: r'totalMilli',
      type: IsarType.long,
    ),
    r'unitPriceMilli': PropertySchema(
      id: 8,
      name: r'unitPriceMilli',
      type: IsarType.long,
    ),
    r'uuid': PropertySchema(id: 9, name: r'uuid', type: IsarType.string),
  },

  estimateSize: _orderItemIsarModelEstimateSize,
  serialize: _orderItemIsarModelSerialize,
  deserialize: _orderItemIsarModelDeserialize,
  deserializeProp: _orderItemIsarModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'orderUuid': IndexSchema(
      id: 6151778030828055414,
      name: r'orderUuid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'orderUuid',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'productId': IndexSchema(
      id: 5580769080710688203,
      name: r'productId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'productId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _orderItemIsarModelGetId,
  getLinks: _orderItemIsarModelGetLinks,
  attach: _orderItemIsarModelAttach,
  version: '3.3.2',
);

int _orderItemIsarModelEstimateSize(
  OrderItemIsarModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.orderUuid.length * 3;
  bytesCount += 3 + object.productName.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _orderItemIsarModelSerialize(
  OrderItemIsarModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.additionsTotalMilli);
  writer.writeLong(offsets[1], object.discountMilli);
  writer.writeString(offsets[2], object.notes);
  writer.writeString(offsets[3], object.orderUuid);
  writer.writeLong(offsets[4], object.productId);
  writer.writeString(offsets[5], object.productName);
  writer.writeLong(offsets[6], object.quantity);
  writer.writeLong(offsets[7], object.totalMilli);
  writer.writeLong(offsets[8], object.unitPriceMilli);
  writer.writeString(offsets[9], object.uuid);
}

OrderItemIsarModel _orderItemIsarModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = OrderItemIsarModel();
  object.additionsTotalMilli = reader.readLong(offsets[0]);
  object.discountMilli = reader.readLong(offsets[1]);
  object.id = id;
  object.notes = reader.readStringOrNull(offsets[2]);
  object.orderUuid = reader.readString(offsets[3]);
  object.productId = reader.readLong(offsets[4]);
  object.productName = reader.readString(offsets[5]);
  object.quantity = reader.readLong(offsets[6]);
  object.totalMilli = reader.readLong(offsets[7]);
  object.unitPriceMilli = reader.readLong(offsets[8]);
  object.uuid = reader.readString(offsets[9]);
  return object;
}

P _orderItemIsarModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _orderItemIsarModelGetId(OrderItemIsarModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _orderItemIsarModelGetLinks(
  OrderItemIsarModel object,
) {
  return [];
}

void _orderItemIsarModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  OrderItemIsarModel object,
) {
  object.id = id;
}

extension OrderItemIsarModelByIndex on IsarCollection<OrderItemIsarModel> {
  Future<OrderItemIsarModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  OrderItemIsarModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<OrderItemIsarModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<OrderItemIsarModel?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(OrderItemIsarModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(OrderItemIsarModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<OrderItemIsarModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(
    List<OrderItemIsarModel> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension OrderItemIsarModelQueryWhereSort
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QWhere> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhere>
  anyProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'productId'),
      );
    });
  }
}

extension OrderItemIsarModelQueryWhere
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QWhereClause> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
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

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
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

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'uuid', value: [uuid]),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  uuidNotEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'uuid',
                lower: [],
                upper: [uuid],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'uuid',
                lower: [uuid],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'uuid',
                lower: [uuid],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'uuid',
                lower: [],
                upper: [uuid],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  orderUuidEqualTo(String orderUuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'orderUuid', value: [orderUuid]),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  orderUuidNotEqualTo(String orderUuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'orderUuid',
                lower: [],
                upper: [orderUuid],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'orderUuid',
                lower: [orderUuid],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'orderUuid',
                lower: [orderUuid],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'orderUuid',
                lower: [],
                upper: [orderUuid],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  productIdEqualTo(int productId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'productId', value: [productId]),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  productIdNotEqualTo(int productId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [],
                upper: [productId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [productId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [productId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'productId',
                lower: [],
                upper: [productId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  productIdGreaterThan(int productId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'productId',
          lower: [productId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  productIdLessThan(int productId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'productId',
          lower: [],
          upper: [productId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterWhereClause>
  productIdBetween(
    int lowerProductId,
    int upperProductId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'productId',
          lower: [lowerProductId],
          includeLower: includeLower,
          upper: [upperProductId],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension OrderItemIsarModelQueryFilter
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QFilterCondition> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  additionsTotalMilliEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'additionsTotalMilli', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  additionsTotalMilliGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'additionsTotalMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  additionsTotalMilliLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'additionsTotalMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  additionsTotalMilliBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'additionsTotalMilli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  discountMilliEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'discountMilli', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  discountMilliGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'discountMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  discountMilliLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'discountMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  discountMilliBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'discountMilli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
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

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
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

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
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

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'notes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'notes',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'orderUuid',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'orderUuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'orderUuid',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'orderUuid', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  orderUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'orderUuid', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'productId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'productId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'productId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'productName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'productName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'productName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productName', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  productNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productName', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  quantityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quantity', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  quantityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'quantity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  quantityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'quantity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  quantityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'quantity',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  totalMilliEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'totalMilli', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  totalMilliGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'totalMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  totalMilliLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'totalMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  totalMilliBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'totalMilli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  unitPriceMilliEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'unitPriceMilli', value: value),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  unitPriceMilliGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'unitPriceMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  unitPriceMilliLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'unitPriceMilli',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  unitPriceMilliBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'unitPriceMilli',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'uuid',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'uuid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'uuid',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'uuid', value: ''),
      );
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterFilterCondition>
  uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'uuid', value: ''),
      );
    });
  }
}

extension OrderItemIsarModelQueryObject
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QFilterCondition> {}

extension OrderItemIsarModelQueryLinks
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QFilterCondition> {}

extension OrderItemIsarModelQuerySortBy
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QSortBy> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByAdditionsTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'additionsTotalMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByAdditionsTotalMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'additionsTotalMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByDiscountMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discountMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByDiscountMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discountMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByOrderUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderUuid', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByOrderUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderUuid', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByProductName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productName', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByProductNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productName', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByTotalMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByUnitPriceMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unitPriceMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByUnitPriceMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unitPriceMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension OrderItemIsarModelQuerySortThenBy
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QSortThenBy> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByAdditionsTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'additionsTotalMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByAdditionsTotalMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'additionsTotalMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByDiscountMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discountMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByDiscountMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discountMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByOrderUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderUuid', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByOrderUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'orderUuid', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByProductName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productName', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByProductNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productName', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByTotalMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByUnitPriceMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unitPriceMilli', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByUnitPriceMilliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unitPriceMilli', Sort.desc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QAfterSortBy>
  thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension OrderItemIsarModelQueryWhereDistinct
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct> {
  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByAdditionsTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'additionsTotalMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByDiscountMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'discountMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByOrderUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'orderUuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByProductName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quantity');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByTotalMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByUnitPriceMilli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unitPriceMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QDistinct>
  distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension OrderItemIsarModelQueryProperty
    on QueryBuilder<OrderItemIsarModel, OrderItemIsarModel, QQueryProperty> {
  QueryBuilder<OrderItemIsarModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations>
  additionsTotalMilliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'additionsTotalMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations>
  discountMilliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'discountMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<OrderItemIsarModel, String, QQueryOperations>
  orderUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'orderUuid');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations> productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<OrderItemIsarModel, String, QQueryOperations>
  productNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productName');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations> quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations> totalMilliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, int, QQueryOperations>
  unitPriceMilliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unitPriceMilli');
    });
  }

  QueryBuilder<OrderItemIsarModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
