// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collections.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetPropertyDocCollection on Isar {
  IsarCollection<PropertyDoc> get properties => this.collection();
}

const PropertyDocSchema = CollectionSchema(
  name: r'PropertyDoc',
  id: -6525160771182708203,
  properties: {
    r'complement': PropertySchema(
      id: 0,
      name: r'complement',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'hasLocation': PropertySchema(
      id: 2,
      name: r'hasLocation',
      type: IsarType.bool,
    ),
    r'latitude': PropertySchema(
      id: 3,
      name: r'latitude',
      type: IsarType.double,
    ),
    r'longitude': PropertySchema(
      id: 4,
      name: r'longitude',
      type: IsarType.double,
    ),
    r'neighborhood': PropertySchema(
      id: 5,
      name: r'neighborhood',
      type: IsarType.string,
    ),
    r'notes': PropertySchema(id: 6, name: r'notes', type: IsarType.string),
    r'number': PropertySchema(id: 7, name: r'number', type: IsarType.string),
    r'serverId': PropertySchema(
      id: 8,
      name: r'serverId',
      type: IsarType.string,
    ),
    r'street': PropertySchema(id: 9, name: r'street', type: IsarType.string),
    r'streetId': PropertySchema(
      id: 10,
      name: r'streetId',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 11,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'type': PropertySchema(id: 12, name: r'type', type: IsarType.string),
    r'unit': PropertySchema(id: 13, name: r'unit', type: IsarType.string),
  },

  estimateSize: _propertyDocEstimateSize,
  serialize: _propertyDocSerialize,
  deserialize: _propertyDocDeserialize,
  deserializeProp: _propertyDocDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _propertyDocGetId,
  getLinks: _propertyDocGetLinks,
  attach: _propertyDocAttach,
  version: '3.4.1',
);

int _propertyDocEstimateSize(
  PropertyDoc object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.complement;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.neighborhood.length * 3;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.number.length * 3;
  {
    final value = object.serverId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.street.length * 3;
  bytesCount += 3 + object.streetId.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.type.length * 3;
  {
    final value = object.unit;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _propertyDocSerialize(
  PropertyDoc object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.complement);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeBool(offsets[2], object.hasLocation);
  writer.writeDouble(offsets[3], object.latitude);
  writer.writeDouble(offsets[4], object.longitude);
  writer.writeString(offsets[5], object.neighborhood);
  writer.writeString(offsets[6], object.notes);
  writer.writeString(offsets[7], object.number);
  writer.writeString(offsets[8], object.serverId);
  writer.writeString(offsets[9], object.street);
  writer.writeString(offsets[10], object.streetId);
  writer.writeString(offsets[11], object.syncStatus);
  writer.writeString(offsets[12], object.type);
  writer.writeString(offsets[13], object.unit);
}

PropertyDoc _propertyDocDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PropertyDoc();
  object.complement = reader.readStringOrNull(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.hasLocation = reader.readBool(offsets[2]);
  object.id = id;
  object.latitude = reader.readDouble(offsets[3]);
  object.longitude = reader.readDouble(offsets[4]);
  object.neighborhood = reader.readString(offsets[5]);
  object.notes = reader.readStringOrNull(offsets[6]);
  object.number = reader.readString(offsets[7]);
  object.serverId = reader.readStringOrNull(offsets[8]);
  object.street = reader.readString(offsets[9]);
  object.streetId = reader.readString(offsets[10]);
  object.syncStatus = reader.readString(offsets[11]);
  object.type = reader.readString(offsets[12]);
  object.unit = reader.readStringOrNull(offsets[13]);
  return object;
}

P _propertyDocDeserializeProp<P>(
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
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _propertyDocGetId(PropertyDoc object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _propertyDocGetLinks(PropertyDoc object) {
  return [];
}

void _propertyDocAttach(
  IsarCollection<dynamic> col,
  Id id,
  PropertyDoc object,
) {
  object.id = id;
}

extension PropertyDocQueryWhereSort
    on QueryBuilder<PropertyDoc, PropertyDoc, QWhere> {
  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PropertyDocQueryWhere
    on QueryBuilder<PropertyDoc, PropertyDoc, QWhereClause> {
  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterWhereClause> idBetween(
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

extension PropertyDocQueryFilter
    on QueryBuilder<PropertyDoc, PropertyDoc, QFilterCondition> {
  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'complement'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'complement'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'complement',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'complement',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'complement',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'complement', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  complementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'complement', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  hasLocationEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'hasLocation', value: value),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> latitudeEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'latitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  latitudeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'latitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  latitudeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'latitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> latitudeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'latitude',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  longitudeEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'longitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  longitudeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'longitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  longitudeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'longitude',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  longitudeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'longitude',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'neighborhood',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'neighborhood',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'neighborhood',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'neighborhood', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  neighborhoodIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'neighborhood', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesLessThan(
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesBetween(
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  numberGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'number',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  numberStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'number',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> numberMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'number',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  numberIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'number', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  numberIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'number', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'serverId'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'serverId'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> serverIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> serverIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'serverId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> serverIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'serverId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'serverId', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  serverIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'serverId', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'street',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'street',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'street',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'street', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'street', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'streetId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> streetIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'streetId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'streetId', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  streetIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'streetId', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'type',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'type',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'type', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'type', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'unit'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  unitIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'unit'),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'unit',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'unit',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'unit',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition> unitIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'unit', value: ''),
      );
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterFilterCondition>
  unitIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'unit', value: ''),
      );
    });
  }
}

extension PropertyDocQueryObject
    on QueryBuilder<PropertyDoc, PropertyDoc, QFilterCondition> {}

extension PropertyDocQueryLinks
    on QueryBuilder<PropertyDoc, PropertyDoc, QFilterCondition> {}

extension PropertyDocQuerySortBy
    on QueryBuilder<PropertyDoc, PropertyDoc, QSortBy> {
  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByComplement() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'complement', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByComplementDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'complement', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByHasLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasLocation', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByHasLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasLocation', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByLatitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByLongitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByNeighborhood() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neighborhood', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy>
  sortByNeighborhoodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neighborhood', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'number', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'number', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByStreet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'street', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByStreetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'street', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByStreetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByStreetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByUnit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unit', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> sortByUnitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unit', Sort.desc);
    });
  }
}

extension PropertyDocQuerySortThenBy
    on QueryBuilder<PropertyDoc, PropertyDoc, QSortThenBy> {
  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByComplement() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'complement', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByComplementDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'complement', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByHasLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasLocation', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByHasLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hasLocation', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByLatitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByLongitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByNeighborhood() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neighborhood', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy>
  thenByNeighborhoodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neighborhood', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'number', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'number', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByStreet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'street', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByStreetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'street', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByStreetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByStreetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByUnit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unit', Sort.asc);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QAfterSortBy> thenByUnitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unit', Sort.desc);
    });
  }
}

extension PropertyDocQueryWhereDistinct
    on QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> {
  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByComplement({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'complement', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByHasLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hasLocation');
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'latitude');
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longitude');
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByNeighborhood({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'neighborhood', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByNotes({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByNumber({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'number', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'serverId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByStreet({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'street', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByStreetId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'streetId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PropertyDoc, PropertyDoc, QDistinct> distinctByUnit({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unit', caseSensitive: caseSensitive);
    });
  }
}

extension PropertyDocQueryProperty
    on QueryBuilder<PropertyDoc, PropertyDoc, QQueryProperty> {
  QueryBuilder<PropertyDoc, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PropertyDoc, String?, QQueryOperations> complementProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'complement');
    });
  }

  QueryBuilder<PropertyDoc, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<PropertyDoc, bool, QQueryOperations> hasLocationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hasLocation');
    });
  }

  QueryBuilder<PropertyDoc, double, QQueryOperations> latitudeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'latitude');
    });
  }

  QueryBuilder<PropertyDoc, double, QQueryOperations> longitudeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longitude');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> neighborhoodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'neighborhood');
    });
  }

  QueryBuilder<PropertyDoc, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> numberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'number');
    });
  }

  QueryBuilder<PropertyDoc, String?, QQueryOperations> serverIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'serverId');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> streetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'street');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> streetIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'streetId');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<PropertyDoc, String, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<PropertyDoc, String?, QQueryOperations> unitProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unit');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetVisitDocCollection on Isar {
  IsarCollection<VisitDoc> get visits => this.collection();
}

const VisitDocSchema = CollectionSchema(
  name: r'VisitDoc',
  id: -5962759292552239211,
  properties: {
    r'actionTaken': PropertySchema(
      id: 0,
      name: r'actionTaken',
      type: IsarType.string,
    ),
    r'hadFocus': PropertySchema(id: 1, name: r'hadFocus', type: IsarType.bool),
    r'observations': PropertySchema(
      id: 2,
      name: r'observations',
      type: IsarType.string,
    ),
    r'photoPath': PropertySchema(
      id: 3,
      name: r'photoPath',
      type: IsarType.string,
    ),
    r'propertyId': PropertySchema(
      id: 4,
      name: r'propertyId',
      type: IsarType.long,
    ),
    r'result': PropertySchema(id: 5, name: r'result', type: IsarType.string),
    r'serverId': PropertySchema(
      id: 6,
      name: r'serverId',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 7,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'visitType': PropertySchema(
      id: 8,
      name: r'visitType',
      type: IsarType.string,
    ),
    r'visitedAt': PropertySchema(
      id: 9,
      name: r'visitedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _visitDocEstimateSize,
  serialize: _visitDocSerialize,
  deserialize: _visitDocDeserialize,
  deserializeProp: _visitDocDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _visitDocGetId,
  getLinks: _visitDocGetLinks,
  attach: _visitDocAttach,
  version: '3.4.1',
);

int _visitDocEstimateSize(
  VisitDoc object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.actionTaken.length * 3;
  {
    final value = object.observations;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.photoPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.result.length * 3;
  {
    final value = object.serverId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.visitType.length * 3;
  return bytesCount;
}

void _visitDocSerialize(
  VisitDoc object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.actionTaken);
  writer.writeBool(offsets[1], object.hadFocus);
  writer.writeString(offsets[2], object.observations);
  writer.writeString(offsets[3], object.photoPath);
  writer.writeLong(offsets[4], object.propertyId);
  writer.writeString(offsets[5], object.result);
  writer.writeString(offsets[6], object.serverId);
  writer.writeString(offsets[7], object.syncStatus);
  writer.writeString(offsets[8], object.visitType);
  writer.writeDateTime(offsets[9], object.visitedAt);
}

VisitDoc _visitDocDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = VisitDoc();
  object.actionTaken = reader.readString(offsets[0]);
  object.hadFocus = reader.readBoolOrNull(offsets[1]);
  object.id = id;
  object.observations = reader.readStringOrNull(offsets[2]);
  object.photoPath = reader.readStringOrNull(offsets[3]);
  object.propertyId = reader.readLong(offsets[4]);
  object.result = reader.readString(offsets[5]);
  object.serverId = reader.readStringOrNull(offsets[6]);
  object.syncStatus = reader.readString(offsets[7]);
  object.visitType = reader.readString(offsets[8]);
  object.visitedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _visitDocDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readBoolOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _visitDocGetId(VisitDoc object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _visitDocGetLinks(VisitDoc object) {
  return [];
}

void _visitDocAttach(IsarCollection<dynamic> col, Id id, VisitDoc object) {
  object.id = id;
}

extension VisitDocQueryWhereSort on QueryBuilder<VisitDoc, VisitDoc, QWhere> {
  QueryBuilder<VisitDoc, VisitDoc, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension VisitDocQueryWhere on QueryBuilder<VisitDoc, VisitDoc, QWhereClause> {
  QueryBuilder<VisitDoc, VisitDoc, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<VisitDoc, VisitDoc, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterWhereClause> idBetween(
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

extension VisitDocQueryFilter
    on QueryBuilder<VisitDoc, VisitDoc, QFilterCondition> {
  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  actionTakenGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actionTaken',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'actionTaken',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'actionTaken',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> actionTakenIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actionTaken', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  actionTakenIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'actionTaken', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> hadFocusIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'hadFocus'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> hadFocusIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'hadFocus'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> hadFocusEqualTo(
    bool? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'hadFocus', value: value),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> idBetween(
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

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'observations'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  observationsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'observations'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  observationsGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'observations',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  observationsStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'observations',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> observationsMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'observations',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  observationsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'observations', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  observationsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'observations', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'photoPath'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'photoPath'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'photoPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'photoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'photoPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> photoPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'photoPath', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  photoPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'photoPath', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> propertyIdEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'propertyId', value: value),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> propertyIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'propertyId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> propertyIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'propertyId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> propertyIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'propertyId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'result',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'result',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'result', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> resultIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'result', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'serverId'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'serverId'),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'serverId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'serverId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'serverId', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> serverIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'serverId', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'visitType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'visitType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'visitType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'visitType', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition>
  visitTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'visitType', value: ''),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'visitedAt', value: value),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'visitedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'visitedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterFilterCondition> visitedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'visitedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension VisitDocQueryObject
    on QueryBuilder<VisitDoc, VisitDoc, QFilterCondition> {}

extension VisitDocQueryLinks
    on QueryBuilder<VisitDoc, VisitDoc, QFilterCondition> {}

extension VisitDocQuerySortBy on QueryBuilder<VisitDoc, VisitDoc, QSortBy> {
  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByActionTaken() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionTaken', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByActionTakenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionTaken', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByHadFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hadFocus', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByHadFocusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hadFocus', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByObservations() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observations', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByObservationsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observations', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoPath', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoPath', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByPropertyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propertyId', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByPropertyIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propertyId', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByVisitType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitType', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByVisitTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitType', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByVisitedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitedAt', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> sortByVisitedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitedAt', Sort.desc);
    });
  }
}

extension VisitDocQuerySortThenBy
    on QueryBuilder<VisitDoc, VisitDoc, QSortThenBy> {
  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByActionTaken() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionTaken', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByActionTakenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionTaken', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByHadFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hadFocus', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByHadFocusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hadFocus', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByObservations() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observations', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByObservationsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observations', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByPhotoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoPath', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByPhotoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoPath', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByPropertyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propertyId', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByPropertyIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propertyId', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByVisitType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitType', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByVisitTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitType', Sort.desc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByVisitedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitedAt', Sort.asc);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QAfterSortBy> thenByVisitedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visitedAt', Sort.desc);
    });
  }
}

extension VisitDocQueryWhereDistinct
    on QueryBuilder<VisitDoc, VisitDoc, QDistinct> {
  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByActionTaken({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionTaken', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByHadFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hadFocus');
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByObservations({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'observations', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByPhotoPath({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'photoPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByPropertyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'propertyId');
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByResult({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'result', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'serverId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByVisitType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'visitType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<VisitDoc, VisitDoc, QDistinct> distinctByVisitedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'visitedAt');
    });
  }
}

extension VisitDocQueryProperty
    on QueryBuilder<VisitDoc, VisitDoc, QQueryProperty> {
  QueryBuilder<VisitDoc, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<VisitDoc, String, QQueryOperations> actionTakenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionTaken');
    });
  }

  QueryBuilder<VisitDoc, bool?, QQueryOperations> hadFocusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hadFocus');
    });
  }

  QueryBuilder<VisitDoc, String?, QQueryOperations> observationsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'observations');
    });
  }

  QueryBuilder<VisitDoc, String?, QQueryOperations> photoPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'photoPath');
    });
  }

  QueryBuilder<VisitDoc, int, QQueryOperations> propertyIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'propertyId');
    });
  }

  QueryBuilder<VisitDoc, String, QQueryOperations> resultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'result');
    });
  }

  QueryBuilder<VisitDoc, String?, QQueryOperations> serverIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'serverId');
    });
  }

  QueryBuilder<VisitDoc, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<VisitDoc, String, QQueryOperations> visitTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'visitType');
    });
  }

  QueryBuilder<VisitDoc, DateTime, QQueryOperations> visitedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'visitedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetStreetDocCollection on Isar {
  IsarCollection<StreetDoc> get catalogStreets => this.collection();
}

const StreetDocSchema = CollectionSchema(
  name: r'StreetDoc',
  id: -2511715322362293010,
  properties: {
    r'bairro': PropertySchema(id: 0, name: r'bairro', type: IsarType.string),
    r'bairroBusca': PropertySchema(
      id: 1,
      name: r'bairroBusca',
      type: IsarType.string,
    ),
    r'busca': PropertySchema(id: 2, name: r'busca', type: IsarType.string),
    r'fonte': PropertySchema(id: 3, name: r'fonte', type: IsarType.string),
    r'geometriaJson': PropertySchema(
      id: 4,
      name: r'geometriaJson',
      type: IsarType.string,
    ),
    r'lat': PropertySchema(id: 5, name: r'lat', type: IsarType.double),
    r'lon': PropertySchema(id: 6, name: r'lon', type: IsarType.double),
    r'municipio': PropertySchema(
      id: 7,
      name: r'municipio',
      type: IsarType.string,
    ),
    r'nome': PropertySchema(id: 8, name: r'nome', type: IsarType.string),
    r'streetId': PropertySchema(
      id: 9,
      name: r'streetId',
      type: IsarType.string,
    ),
  },

  estimateSize: _streetDocEstimateSize,
  serialize: _streetDocSerialize,
  deserialize: _streetDocDeserialize,
  deserializeProp: _streetDocDeserializeProp,
  idName: r'id',
  indexes: {
    r'streetId': IndexSchema(
      id: 5865891587032271327,
      name: r'streetId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'streetId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'bairroBusca': IndexSchema(
      id: 4286904260594006979,
      name: r'bairroBusca',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'bairroBusca',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _streetDocGetId,
  getLinks: _streetDocGetLinks,
  attach: _streetDocAttach,
  version: '3.4.1',
);

int _streetDocEstimateSize(
  StreetDoc object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.bairro.length * 3;
  bytesCount += 3 + object.bairroBusca.length * 3;
  bytesCount += 3 + object.busca.length * 3;
  bytesCount += 3 + object.fonte.length * 3;
  {
    final value = object.geometriaJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.municipio.length * 3;
  bytesCount += 3 + object.nome.length * 3;
  bytesCount += 3 + object.streetId.length * 3;
  return bytesCount;
}

void _streetDocSerialize(
  StreetDoc object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.bairro);
  writer.writeString(offsets[1], object.bairroBusca);
  writer.writeString(offsets[2], object.busca);
  writer.writeString(offsets[3], object.fonte);
  writer.writeString(offsets[4], object.geometriaJson);
  writer.writeDouble(offsets[5], object.lat);
  writer.writeDouble(offsets[6], object.lon);
  writer.writeString(offsets[7], object.municipio);
  writer.writeString(offsets[8], object.nome);
  writer.writeString(offsets[9], object.streetId);
}

StreetDoc _streetDocDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StreetDoc();
  object.bairro = reader.readString(offsets[0]);
  object.bairroBusca = reader.readString(offsets[1]);
  object.busca = reader.readString(offsets[2]);
  object.fonte = reader.readString(offsets[3]);
  object.geometriaJson = reader.readStringOrNull(offsets[4]);
  object.id = id;
  object.lat = reader.readDouble(offsets[5]);
  object.lon = reader.readDouble(offsets[6]);
  object.municipio = reader.readString(offsets[7]);
  object.nome = reader.readString(offsets[8]);
  object.streetId = reader.readString(offsets[9]);
  return object;
}

P _streetDocDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _streetDocGetId(StreetDoc object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _streetDocGetLinks(StreetDoc object) {
  return [];
}

void _streetDocAttach(IsarCollection<dynamic> col, Id id, StreetDoc object) {
  object.id = id;
}

extension StreetDocByIndex on IsarCollection<StreetDoc> {
  Future<StreetDoc?> getByStreetId(String streetId) {
    return getByIndex(r'streetId', [streetId]);
  }

  StreetDoc? getByStreetIdSync(String streetId) {
    return getByIndexSync(r'streetId', [streetId]);
  }

  Future<bool> deleteByStreetId(String streetId) {
    return deleteByIndex(r'streetId', [streetId]);
  }

  bool deleteByStreetIdSync(String streetId) {
    return deleteByIndexSync(r'streetId', [streetId]);
  }

  Future<List<StreetDoc?>> getAllByStreetId(List<String> streetIdValues) {
    final values = streetIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'streetId', values);
  }

  List<StreetDoc?> getAllByStreetIdSync(List<String> streetIdValues) {
    final values = streetIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'streetId', values);
  }

  Future<int> deleteAllByStreetId(List<String> streetIdValues) {
    final values = streetIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'streetId', values);
  }

  int deleteAllByStreetIdSync(List<String> streetIdValues) {
    final values = streetIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'streetId', values);
  }

  Future<Id> putByStreetId(StreetDoc object) {
    return putByIndex(r'streetId', object);
  }

  Id putByStreetIdSync(StreetDoc object, {bool saveLinks = true}) {
    return putByIndexSync(r'streetId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByStreetId(List<StreetDoc> objects) {
    return putAllByIndex(r'streetId', objects);
  }

  List<Id> putAllByStreetIdSync(
    List<StreetDoc> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'streetId', objects, saveLinks: saveLinks);
  }
}

extension StreetDocQueryWhereSort
    on QueryBuilder<StreetDoc, StreetDoc, QWhere> {
  QueryBuilder<StreetDoc, StreetDoc, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StreetDocQueryWhere
    on QueryBuilder<StreetDoc, StreetDoc, QWhereClause> {
  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> idBetween(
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

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> streetIdEqualTo(
    String streetId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'streetId', value: [streetId]),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> streetIdNotEqualTo(
    String streetId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'streetId',
                lower: [],
                upper: [streetId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'streetId',
                lower: [streetId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'streetId',
                lower: [streetId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'streetId',
                lower: [],
                upper: [streetId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> bairroBuscaEqualTo(
    String bairroBusca,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'bairroBusca',
          value: [bairroBusca],
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterWhereClause> bairroBuscaNotEqualTo(
    String bairroBusca,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'bairroBusca',
                lower: [],
                upper: [bairroBusca],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'bairroBusca',
                lower: [bairroBusca],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'bairroBusca',
                lower: [bairroBusca],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'bairroBusca',
                lower: [],
                upper: [bairroBusca],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension StreetDocQueryFilter
    on QueryBuilder<StreetDoc, StreetDoc, QFilterCondition> {
  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bairro',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'bairro',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'bairro',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bairro', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'bairro', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  bairroBuscaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bairroBusca',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  bairroBuscaStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'bairroBusca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> bairroBuscaMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'bairroBusca',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  bairroBuscaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bairroBusca', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  bairroBuscaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'bairroBusca', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'busca',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'busca',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'busca',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'busca', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> buscaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'busca', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fonte',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'fonte',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'fonte',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fonte', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> fonteIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'fonte', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'geometriaJson'),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'geometriaJson'),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'geometriaJson',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'geometriaJson',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'geometriaJson',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'geometriaJson', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  geometriaJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'geometriaJson', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> idBetween(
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

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> latEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lat',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> latGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lat',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> latLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lat',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> latBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lat',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> lonEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lon',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> lonGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lon',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> lonLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lon',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> lonBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lon',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  municipioGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'municipio',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'municipio',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> municipioIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipio', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  municipioIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipio', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nome',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nome',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nome', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> nomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nome', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'streetId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'streetId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'streetId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition> streetIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'streetId', value: ''),
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterFilterCondition>
  streetIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'streetId', value: ''),
      );
    });
  }
}

extension StreetDocQueryObject
    on QueryBuilder<StreetDoc, StreetDoc, QFilterCondition> {}

extension StreetDocQueryLinks
    on QueryBuilder<StreetDoc, StreetDoc, QFilterCondition> {}

extension StreetDocQuerySortBy on QueryBuilder<StreetDoc, StreetDoc, QSortBy> {
  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBairro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairro', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBairroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairro', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBairroBusca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairroBusca', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBairroBuscaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairroBusca', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBusca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'busca', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByBuscaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'busca', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByFonte() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fonte', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByFonteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fonte', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByGeometriaJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'geometriaJson', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByGeometriaJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'geometriaJson', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lat', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByLatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lat', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByLon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lon', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByLonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lon', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByMunicipio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByMunicipioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByStreetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> sortByStreetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.desc);
    });
  }
}

extension StreetDocQuerySortThenBy
    on QueryBuilder<StreetDoc, StreetDoc, QSortThenBy> {
  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBairro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairro', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBairroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairro', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBairroBusca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairroBusca', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBairroBuscaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairroBusca', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBusca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'busca', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByBuscaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'busca', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByFonte() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fonte', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByFonteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fonte', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByGeometriaJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'geometriaJson', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByGeometriaJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'geometriaJson', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lat', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByLatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lat', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByLon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lon', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByLonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lon', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByMunicipio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByMunicipioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.desc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByStreetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.asc);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QAfterSortBy> thenByStreetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'streetId', Sort.desc);
    });
  }
}

extension StreetDocQueryWhereDistinct
    on QueryBuilder<StreetDoc, StreetDoc, QDistinct> {
  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByBairro({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bairro', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByBairroBusca({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bairroBusca', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByBusca({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'busca', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByFonte({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fonte', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByGeometriaJson({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'geometriaJson',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lat');
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByLon() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lon');
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByMunicipio({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipio', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByNome({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nome', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StreetDoc, StreetDoc, QDistinct> distinctByStreetId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'streetId', caseSensitive: caseSensitive);
    });
  }
}

extension StreetDocQueryProperty
    on QueryBuilder<StreetDoc, StreetDoc, QQueryProperty> {
  QueryBuilder<StreetDoc, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> bairroProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bairro');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> bairroBuscaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bairroBusca');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> buscaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'busca');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> fonteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fonte');
    });
  }

  QueryBuilder<StreetDoc, String?, QQueryOperations> geometriaJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'geometriaJson');
    });
  }

  QueryBuilder<StreetDoc, double, QQueryOperations> latProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lat');
    });
  }

  QueryBuilder<StreetDoc, double, QQueryOperations> lonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lon');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> municipioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipio');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> nomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nome');
    });
  }

  QueryBuilder<StreetDoc, String, QQueryOperations> streetIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'streetId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetNeighborhoodDocCollection on Isar {
  IsarCollection<NeighborhoodDoc> get catalogNeighborhoods => this.collection();
}

const NeighborhoodDocSchema = CollectionSchema(
  name: r'NeighborhoodDoc',
  id: -4604737060209174576,
  properties: {
    r'municipio': PropertySchema(
      id: 0,
      name: r'municipio',
      type: IsarType.string,
    ),
    r'nome': PropertySchema(id: 1, name: r'nome', type: IsarType.string),
    r'qtdRuas': PropertySchema(id: 2, name: r'qtdRuas', type: IsarType.long),
  },

  estimateSize: _neighborhoodDocEstimateSize,
  serialize: _neighborhoodDocSerialize,
  deserialize: _neighborhoodDocDeserialize,
  deserializeProp: _neighborhoodDocDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _neighborhoodDocGetId,
  getLinks: _neighborhoodDocGetLinks,
  attach: _neighborhoodDocAttach,
  version: '3.4.1',
);

int _neighborhoodDocEstimateSize(
  NeighborhoodDoc object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.municipio.length * 3;
  bytesCount += 3 + object.nome.length * 3;
  return bytesCount;
}

void _neighborhoodDocSerialize(
  NeighborhoodDoc object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.municipio);
  writer.writeString(offsets[1], object.nome);
  writer.writeLong(offsets[2], object.qtdRuas);
}

NeighborhoodDoc _neighborhoodDocDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = NeighborhoodDoc();
  object.id = id;
  object.municipio = reader.readString(offsets[0]);
  object.nome = reader.readString(offsets[1]);
  object.qtdRuas = reader.readLong(offsets[2]);
  return object;
}

P _neighborhoodDocDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _neighborhoodDocGetId(NeighborhoodDoc object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _neighborhoodDocGetLinks(NeighborhoodDoc object) {
  return [];
}

void _neighborhoodDocAttach(
  IsarCollection<dynamic> col,
  Id id,
  NeighborhoodDoc object,
) {
  object.id = id;
}

extension NeighborhoodDocQueryWhereSort
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QWhere> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension NeighborhoodDocQueryWhere
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QWhereClause> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhereClause>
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

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterWhereClause> idBetween(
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

extension NeighborhoodDocQueryFilter
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QFilterCondition> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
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

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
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

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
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

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'municipio',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'municipio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'municipio',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipio', value: ''),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  municipioIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipio', value: ''),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nome',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nome',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nome', value: ''),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  nomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nome', value: ''),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  qtdRuasEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtdRuas', value: value),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  qtdRuasGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtdRuas',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  qtdRuasLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtdRuas',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterFilterCondition>
  qtdRuasBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtdRuas',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension NeighborhoodDocQueryObject
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QFilterCondition> {}

extension NeighborhoodDocQueryLinks
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QFilterCondition> {}

extension NeighborhoodDocQuerySortBy
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QSortBy> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  sortByMunicipio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  sortByMunicipioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.desc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> sortByNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  sortByNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.desc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> sortByQtdRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtdRuas', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  sortByQtdRuasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtdRuas', Sort.desc);
    });
  }
}

extension NeighborhoodDocQuerySortThenBy
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QSortThenBy> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  thenByMunicipio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  thenByMunicipioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipio', Sort.desc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> thenByNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  thenByNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nome', Sort.desc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy> thenByQtdRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtdRuas', Sort.asc);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QAfterSortBy>
  thenByQtdRuasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtdRuas', Sort.desc);
    });
  }
}

extension NeighborhoodDocQueryWhereDistinct
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QDistinct> {
  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QDistinct>
  distinctByMunicipio({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipio', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QDistinct> distinctByNome({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nome', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QDistinct>
  distinctByQtdRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtdRuas');
    });
  }
}

extension NeighborhoodDocQueryProperty
    on QueryBuilder<NeighborhoodDoc, NeighborhoodDoc, QQueryProperty> {
  QueryBuilder<NeighborhoodDoc, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<NeighborhoodDoc, String, QQueryOperations> municipioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipio');
    });
  }

  QueryBuilder<NeighborhoodDoc, String, QQueryOperations> nomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nome');
    });
  }

  QueryBuilder<NeighborhoodDoc, int, QQueryOperations> qtdRuasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtdRuas');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetCatalogMetaDocCollection on Isar {
  IsarCollection<CatalogMetaDoc> get catalogMeta => this.collection();
}

const CatalogMetaDocSchema = CollectionSchema(
  name: r'CatalogMetaDoc',
  id: 6631114045857968884,
  properties: {
    r'bairros': PropertySchema(id: 0, name: r'bairros', type: IsarType.long),
    r'checkedAt': PropertySchema(
      id: 1,
      name: r'checkedAt',
      type: IsarType.dateTime,
    ),
    r'ruas': PropertySchema(id: 2, name: r'ruas', type: IsarType.long),
    r'syncedAt': PropertySchema(
      id: 3,
      name: r'syncedAt',
      type: IsarType.dateTime,
    ),
    r'versao': PropertySchema(id: 4, name: r'versao', type: IsarType.string),
  },

  estimateSize: _catalogMetaDocEstimateSize,
  serialize: _catalogMetaDocSerialize,
  deserialize: _catalogMetaDocDeserialize,
  deserializeProp: _catalogMetaDocDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _catalogMetaDocGetId,
  getLinks: _catalogMetaDocGetLinks,
  attach: _catalogMetaDocAttach,
  version: '3.4.1',
);

int _catalogMetaDocEstimateSize(
  CatalogMetaDoc object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.versao.length * 3;
  return bytesCount;
}

void _catalogMetaDocSerialize(
  CatalogMetaDoc object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.bairros);
  writer.writeDateTime(offsets[1], object.checkedAt);
  writer.writeLong(offsets[2], object.ruas);
  writer.writeDateTime(offsets[3], object.syncedAt);
  writer.writeString(offsets[4], object.versao);
}

CatalogMetaDoc _catalogMetaDocDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CatalogMetaDoc();
  object.bairros = reader.readLong(offsets[0]);
  object.checkedAt = reader.readDateTimeOrNull(offsets[1]);
  object.id = id;
  object.ruas = reader.readLong(offsets[2]);
  object.syncedAt = reader.readDateTimeOrNull(offsets[3]);
  object.versao = reader.readString(offsets[4]);
  return object;
}

P _catalogMetaDocDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _catalogMetaDocGetId(CatalogMetaDoc object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _catalogMetaDocGetLinks(CatalogMetaDoc object) {
  return [];
}

void _catalogMetaDocAttach(
  IsarCollection<dynamic> col,
  Id id,
  CatalogMetaDoc object,
) {
  object.id = id;
}

extension CatalogMetaDocQueryWhereSort
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QWhere> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CatalogMetaDocQueryWhere
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QWhereClause> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterWhereClause> idBetween(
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

extension CatalogMetaDocQueryFilter
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QFilterCondition> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  bairrosEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bairros', value: value),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  bairrosGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bairros',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  bairrosLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bairros',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  bairrosBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bairros',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'checkedAt'),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'checkedAt'),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'checkedAt', value: value),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'checkedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'checkedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  checkedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'checkedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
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

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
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

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition> idBetween(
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

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  ruasEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'ruas', value: value),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  ruasGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'ruas',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  ruasLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'ruas',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  ruasBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'ruas',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'syncedAt'),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'syncedAt'),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncedAt', value: value),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  syncedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'versao',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'versao',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'versao',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'versao', value: ''),
      );
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterFilterCondition>
  versaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'versao', value: ''),
      );
    });
  }
}

extension CatalogMetaDocQueryObject
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QFilterCondition> {}

extension CatalogMetaDocQueryLinks
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QFilterCondition> {}

extension CatalogMetaDocQuerySortBy
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QSortBy> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortByBairros() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairros', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  sortByBairrosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairros', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortByCheckedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checkedAt', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  sortByCheckedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checkedAt', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortByRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ruas', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortByRuasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ruas', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortBySyncedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncedAt', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  sortBySyncedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncedAt', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> sortByVersao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versao', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  sortByVersaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versao', Sort.desc);
    });
  }
}

extension CatalogMetaDocQuerySortThenBy
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QSortThenBy> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByBairros() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairros', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  thenByBairrosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bairros', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByCheckedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checkedAt', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  thenByCheckedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'checkedAt', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ruas', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByRuasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ruas', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenBySyncedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncedAt', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  thenBySyncedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncedAt', Sort.desc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy> thenByVersao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versao', Sort.asc);
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QAfterSortBy>
  thenByVersaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versao', Sort.desc);
    });
  }
}

extension CatalogMetaDocQueryWhereDistinct
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct> {
  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct> distinctByBairros() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bairros');
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct>
  distinctByCheckedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'checkedAt');
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct> distinctByRuas() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ruas');
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct> distinctBySyncedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncedAt');
    });
  }

  QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QDistinct> distinctByVersao({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'versao', caseSensitive: caseSensitive);
    });
  }
}

extension CatalogMetaDocQueryProperty
    on QueryBuilder<CatalogMetaDoc, CatalogMetaDoc, QQueryProperty> {
  QueryBuilder<CatalogMetaDoc, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CatalogMetaDoc, int, QQueryOperations> bairrosProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bairros');
    });
  }

  QueryBuilder<CatalogMetaDoc, DateTime?, QQueryOperations>
  checkedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'checkedAt');
    });
  }

  QueryBuilder<CatalogMetaDoc, int, QQueryOperations> ruasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ruas');
    });
  }

  QueryBuilder<CatalogMetaDoc, DateTime?, QQueryOperations> syncedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncedAt');
    });
  }

  QueryBuilder<CatalogMetaDoc, String, QQueryOperations> versaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'versao');
    });
  }
}
