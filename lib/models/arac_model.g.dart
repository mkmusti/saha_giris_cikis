// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arac_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAracKayitCollection on Isar {
  IsarCollection<AracKayit> get aracKayits => this.collection();
}

const AracKayitSchema = CollectionSchema(
  name: r'AracKayit',
  id: -6551652498881194572,
  properties: {
    r'firma': PropertySchema(
      id: 0,
      name: r'firma',
      type: IsarType.string,
    ),
    r'plaka': PropertySchema(
      id: 1,
      name: r'plaka',
      type: IsarType.string,
    ),
    r'sonGelisZamani': PropertySchema(
      id: 2,
      name: r'sonGelisZamani',
      type: IsarType.dateTime,
    ),
    r'sonKm': PropertySchema(
      id: 3,
      name: r'sonKm',
      type: IsarType.long,
    ),
    r'varsayilanSebep': PropertySchema(
      id: 4,
      name: r'varsayilanSebep',
      type: IsarType.string,
    )
  },
  estimateSize: _aracKayitEstimateSize,
  serialize: _aracKayitSerialize,
  deserialize: _aracKayitDeserialize,
  deserializeProp: _aracKayitDeserializeProp,
  idName: r'id',
  indexes: {
    r'plaka': IndexSchema(
      id: 8260672982556231383,
      name: r'plaka',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'plaka',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _aracKayitGetId,
  getLinks: _aracKayitGetLinks,
  attach: _aracKayitAttach,
  version: '3.1.0+1',
);

int _aracKayitEstimateSize(
  AracKayit object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.firma.length * 3;
  bytesCount += 3 + object.plaka.length * 3;
  {
    final value = object.varsayilanSebep;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _aracKayitSerialize(
  AracKayit object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.firma);
  writer.writeString(offsets[1], object.plaka);
  writer.writeDateTime(offsets[2], object.sonGelisZamani);
  writer.writeLong(offsets[3], object.sonKm);
  writer.writeString(offsets[4], object.varsayilanSebep);
}

AracKayit _aracKayitDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AracKayit();
  object.firma = reader.readString(offsets[0]);
  object.id = id;
  object.plaka = reader.readString(offsets[1]);
  object.sonGelisZamani = reader.readDateTimeOrNull(offsets[2]);
  object.sonKm = reader.readLongOrNull(offsets[3]);
  object.varsayilanSebep = reader.readStringOrNull(offsets[4]);
  return object;
}

P _aracKayitDeserializeProp<P>(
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
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _aracKayitGetId(AracKayit object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _aracKayitGetLinks(AracKayit object) {
  return [];
}

void _aracKayitAttach(IsarCollection<dynamic> col, Id id, AracKayit object) {
  object.id = id;
}

extension AracKayitByIndex on IsarCollection<AracKayit> {
  Future<AracKayit?> getByPlaka(String plaka) {
    return getByIndex(r'plaka', [plaka]);
  }

  AracKayit? getByPlakaSync(String plaka) {
    return getByIndexSync(r'plaka', [plaka]);
  }

  Future<bool> deleteByPlaka(String plaka) {
    return deleteByIndex(r'plaka', [plaka]);
  }

  bool deleteByPlakaSync(String plaka) {
    return deleteByIndexSync(r'plaka', [plaka]);
  }

  Future<List<AracKayit?>> getAllByPlaka(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return getAllByIndex(r'plaka', values);
  }

  List<AracKayit?> getAllByPlakaSync(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'plaka', values);
  }

  Future<int> deleteAllByPlaka(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'plaka', values);
  }

  int deleteAllByPlakaSync(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'plaka', values);
  }

  Future<Id> putByPlaka(AracKayit object) {
    return putByIndex(r'plaka', object);
  }

  Id putByPlakaSync(AracKayit object, {bool saveLinks = true}) {
    return putByIndexSync(r'plaka', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByPlaka(List<AracKayit> objects) {
    return putAllByIndex(r'plaka', objects);
  }

  List<Id> putAllByPlakaSync(List<AracKayit> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'plaka', objects, saveLinks: saveLinks);
  }
}

extension AracKayitQueryWhereSort
    on QueryBuilder<AracKayit, AracKayit, QWhere> {
  QueryBuilder<AracKayit, AracKayit, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AracKayitQueryWhere
    on QueryBuilder<AracKayit, AracKayit, QWhereClause> {
  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> plakaEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'plaka',
        value: [plaka],
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterWhereClause> plakaNotEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ));
      }
    });
  }
}

extension AracKayitQueryFilter
    on QueryBuilder<AracKayit, AracKayit, QFilterCondition> {
  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'firma',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'firma',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firma',
        value: '',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> firmaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'firma',
        value: '',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'plaka',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'plaka',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: '',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> plakaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'plaka',
        value: '',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'sonGelisZamani',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'sonGelisZamani',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sonGelisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sonGelisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sonGelisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      sonGelisZamaniBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sonGelisZamani',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'sonKm',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'sonKm',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sonKm',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sonKm',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sonKm',
        value: value,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition> sonKmBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sonKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'varsayilanSebep',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'varsayilanSebep',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'varsayilanSebep',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'varsayilanSebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'varsayilanSebep',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'varsayilanSebep',
        value: '',
      ));
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterFilterCondition>
      varsayilanSebepIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'varsayilanSebep',
        value: '',
      ));
    });
  }
}

extension AracKayitQueryObject
    on QueryBuilder<AracKayit, AracKayit, QFilterCondition> {}

extension AracKayitQueryLinks
    on QueryBuilder<AracKayit, AracKayit, QFilterCondition> {}

extension AracKayitQuerySortBy on QueryBuilder<AracKayit, AracKayit, QSortBy> {
  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByFirma() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByFirmaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortBySonGelisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonGelisZamani', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortBySonGelisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonGelisZamani', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortBySonKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonKm', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortBySonKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonKm', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByVarsayilanSebep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'varsayilanSebep', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> sortByVarsayilanSebepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'varsayilanSebep', Sort.desc);
    });
  }
}

extension AracKayitQuerySortThenBy
    on QueryBuilder<AracKayit, AracKayit, QSortThenBy> {
  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByFirma() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByFirmaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenBySonGelisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonGelisZamani', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenBySonGelisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonGelisZamani', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenBySonKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonKm', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenBySonKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sonKm', Sort.desc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByVarsayilanSebep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'varsayilanSebep', Sort.asc);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QAfterSortBy> thenByVarsayilanSebepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'varsayilanSebep', Sort.desc);
    });
  }
}

extension AracKayitQueryWhereDistinct
    on QueryBuilder<AracKayit, AracKayit, QDistinct> {
  QueryBuilder<AracKayit, AracKayit, QDistinct> distinctByFirma(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'firma', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QDistinct> distinctByPlaka(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'plaka', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AracKayit, AracKayit, QDistinct> distinctBySonGelisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sonGelisZamani');
    });
  }

  QueryBuilder<AracKayit, AracKayit, QDistinct> distinctBySonKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sonKm');
    });
  }

  QueryBuilder<AracKayit, AracKayit, QDistinct> distinctByVarsayilanSebep(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'varsayilanSebep',
          caseSensitive: caseSensitive);
    });
  }
}

extension AracKayitQueryProperty
    on QueryBuilder<AracKayit, AracKayit, QQueryProperty> {
  QueryBuilder<AracKayit, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AracKayit, String, QQueryOperations> firmaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'firma');
    });
  }

  QueryBuilder<AracKayit, String, QQueryOperations> plakaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'plaka');
    });
  }

  QueryBuilder<AracKayit, DateTime?, QQueryOperations>
      sonGelisZamaniProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sonGelisZamani');
    });
  }

  QueryBuilder<AracKayit, int?, QQueryOperations> sonKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sonKm');
    });
  }

  QueryBuilder<AracKayit, String?, QQueryOperations> varsayilanSebepProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'varsayilanSebep');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGirisLogCollection on Isar {
  IsarCollection<GirisLog> get girisLogs => this.collection();
}

const GirisLogSchema = CollectionSchema(
  name: r'GirisLog',
  id: 6047497268832432101,
  properties: {
    r'cikisKm': PropertySchema(
      id: 0,
      name: r'cikisKm',
      type: IsarType.long,
    ),
    r'cikisZamani': PropertySchema(
      id: 1,
      name: r'cikisZamani',
      type: IsarType.dateTime,
    ),
    r'firma': PropertySchema(
      id: 2,
      name: r'firma',
      type: IsarType.string,
    ),
    r'fotoBytes': PropertySchema(
      id: 3,
      name: r'fotoBytes',
      type: IsarType.longList,
    ),
    r'girisKm': PropertySchema(
      id: 4,
      name: r'girisKm',
      type: IsarType.long,
    ),
    r'girisZamani': PropertySchema(
      id: 5,
      name: r'girisZamani',
      type: IsarType.dateTime,
    ),
    r'icerideMi': PropertySchema(
      id: 6,
      name: r'icerideMi',
      type: IsarType.bool,
    ),
    r'ozelAracGorevi': PropertySchema(
      id: 7,
      name: r'ozelAracGorevi',
      type: IsarType.bool,
    ),
    r'plaka': PropertySchema(
      id: 8,
      name: r'plaka',
      type: IsarType.string,
    ),
    r'sebep': PropertySchema(
      id: 9,
      name: r'sebep',
      type: IsarType.string,
    )
  },
  estimateSize: _girisLogEstimateSize,
  serialize: _girisLogSerialize,
  deserialize: _girisLogDeserialize,
  deserializeProp: _girisLogDeserializeProp,
  idName: r'id',
  indexes: {
    r'plaka': IndexSchema(
      id: 8260672982556231383,
      name: r'plaka',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'plaka',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'girisZamani': IndexSchema(
      id: 8942430131079900181,
      name: r'girisZamani',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'girisZamani',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _girisLogGetId,
  getLinks: _girisLogGetLinks,
  attach: _girisLogAttach,
  version: '3.1.0+1',
);

int _girisLogEstimateSize(
  GirisLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.firma.length * 3;
  {
    final value = object.fotoBytes;
    if (value != null) {
      bytesCount += 3 + value.length * 8;
    }
  }
  bytesCount += 3 + object.plaka.length * 3;
  bytesCount += 3 + object.sebep.length * 3;
  return bytesCount;
}

void _girisLogSerialize(
  GirisLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cikisKm);
  writer.writeDateTime(offsets[1], object.cikisZamani);
  writer.writeString(offsets[2], object.firma);
  writer.writeLongList(offsets[3], object.fotoBytes);
  writer.writeLong(offsets[4], object.girisKm);
  writer.writeDateTime(offsets[5], object.girisZamani);
  writer.writeBool(offsets[6], object.icerideMi);
  writer.writeBool(offsets[7], object.ozelAracGorevi);
  writer.writeString(offsets[8], object.plaka);
  writer.writeString(offsets[9], object.sebep);
}

GirisLog _girisLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GirisLog();
  object.cikisKm = reader.readLongOrNull(offsets[0]);
  object.cikisZamani = reader.readDateTimeOrNull(offsets[1]);
  object.firma = reader.readString(offsets[2]);
  object.fotoBytes = reader.readLongList(offsets[3]);
  object.girisKm = reader.readLongOrNull(offsets[4]);
  object.girisZamani = reader.readDateTime(offsets[5]);
  object.icerideMi = reader.readBool(offsets[6]);
  object.id = id;
  object.ozelAracGorevi = reader.readBool(offsets[7]);
  object.plaka = reader.readString(offsets[8]);
  object.sebep = reader.readString(offsets[9]);
  return object;
}

P _girisLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLongList(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _girisLogGetId(GirisLog object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _girisLogGetLinks(GirisLog object) {
  return [];
}

void _girisLogAttach(IsarCollection<dynamic> col, Id id, GirisLog object) {
  object.id = id;
}

extension GirisLogQueryWhereSort on QueryBuilder<GirisLog, GirisLog, QWhere> {
  QueryBuilder<GirisLog, GirisLog, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhere> anyGirisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'girisZamani'),
      );
    });
  }
}

extension GirisLogQueryWhere on QueryBuilder<GirisLog, GirisLog, QWhereClause> {
  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> plakaEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'plaka',
        value: [plaka],
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> plakaNotEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> girisZamaniEqualTo(
      DateTime girisZamani) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'girisZamani',
        value: [girisZamani],
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> girisZamaniNotEqualTo(
      DateTime girisZamani) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'girisZamani',
              lower: [],
              upper: [girisZamani],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'girisZamani',
              lower: [girisZamani],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'girisZamani',
              lower: [girisZamani],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'girisZamani',
              lower: [],
              upper: [girisZamani],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> girisZamaniGreaterThan(
    DateTime girisZamani, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'girisZamani',
        lower: [girisZamani],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> girisZamaniLessThan(
    DateTime girisZamani, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'girisZamani',
        lower: [],
        upper: [girisZamani],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterWhereClause> girisZamaniBetween(
    DateTime lowerGirisZamani,
    DateTime upperGirisZamani, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'girisZamani',
        lower: [lowerGirisZamani],
        includeLower: includeLower,
        upper: [upperGirisZamani],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension GirisLogQueryFilter
    on QueryBuilder<GirisLog, GirisLog, QFilterCondition> {
  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cikisKm',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cikisKm',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cikisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cikisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cikisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisKmBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cikisKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisZamaniIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cikisZamani',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      cikisZamaniIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cikisZamani',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisZamaniEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cikisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      cikisZamaniGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cikisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisZamaniLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cikisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> cikisZamaniBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cikisZamani',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'firma',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'firma',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'firma',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firma',
        value: '',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> firmaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'firma',
        value: '',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> fotoBytesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fotoBytes',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> fotoBytesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fotoBytes',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fotoBytes',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fotoBytes',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fotoBytes',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fotoBytes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> fotoBytesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      fotoBytesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'fotoBytes',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'girisKm',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'girisKm',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'girisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'girisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'girisKm',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisKmBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'girisKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisZamaniEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'girisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition>
      girisZamaniGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'girisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisZamaniLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'girisZamani',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> girisZamaniBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'girisZamani',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> icerideMiEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'icerideMi',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> ozelAracGoreviEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ozelAracGorevi',
        value: value,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'plaka',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'plaka',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: '',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> plakaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'plaka',
        value: '',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sebep',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sebep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sebep',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sebep',
        value: '',
      ));
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterFilterCondition> sebepIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sebep',
        value: '',
      ));
    });
  }
}

extension GirisLogQueryObject
    on QueryBuilder<GirisLog, GirisLog, QFilterCondition> {}

extension GirisLogQueryLinks
    on QueryBuilder<GirisLog, GirisLog, QFilterCondition> {}

extension GirisLogQuerySortBy on QueryBuilder<GirisLog, GirisLog, QSortBy> {
  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByCikisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisKm', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByCikisKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisKm', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByCikisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisZamani', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByCikisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisZamani', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByFirma() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByFirmaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByGirisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisKm', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByGirisKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisKm', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByGirisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisZamani', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByGirisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisZamani', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByIcerideMi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icerideMi', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByIcerideMiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icerideMi', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByOzelAracGorevi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ozelAracGorevi', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByOzelAracGoreviDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ozelAracGorevi', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortBySebep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sebep', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> sortBySebepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sebep', Sort.desc);
    });
  }
}

extension GirisLogQuerySortThenBy
    on QueryBuilder<GirisLog, GirisLog, QSortThenBy> {
  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByCikisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisKm', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByCikisKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisKm', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByCikisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisZamani', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByCikisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cikisZamani', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByFirma() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByFirmaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firma', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByGirisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisKm', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByGirisKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisKm', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByGirisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisZamani', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByGirisZamaniDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'girisZamani', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByIcerideMi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icerideMi', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByIcerideMiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icerideMi', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByOzelAracGorevi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ozelAracGorevi', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByOzelAracGoreviDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ozelAracGorevi', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenBySebep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sebep', Sort.asc);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QAfterSortBy> thenBySebepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sebep', Sort.desc);
    });
  }
}

extension GirisLogQueryWhereDistinct
    on QueryBuilder<GirisLog, GirisLog, QDistinct> {
  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByCikisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cikisKm');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByCikisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cikisZamani');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByFirma(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'firma', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByFotoBytes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fotoBytes');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByGirisKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'girisKm');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByGirisZamani() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'girisZamani');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByIcerideMi() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'icerideMi');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByOzelAracGorevi() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ozelAracGorevi');
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctByPlaka(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'plaka', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GirisLog, GirisLog, QDistinct> distinctBySebep(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sebep', caseSensitive: caseSensitive);
    });
  }
}

extension GirisLogQueryProperty
    on QueryBuilder<GirisLog, GirisLog, QQueryProperty> {
  QueryBuilder<GirisLog, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GirisLog, int?, QQueryOperations> cikisKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cikisKm');
    });
  }

  QueryBuilder<GirisLog, DateTime?, QQueryOperations> cikisZamaniProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cikisZamani');
    });
  }

  QueryBuilder<GirisLog, String, QQueryOperations> firmaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'firma');
    });
  }

  QueryBuilder<GirisLog, List<int>?, QQueryOperations> fotoBytesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fotoBytes');
    });
  }

  QueryBuilder<GirisLog, int?, QQueryOperations> girisKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'girisKm');
    });
  }

  QueryBuilder<GirisLog, DateTime, QQueryOperations> girisZamaniProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'girisZamani');
    });
  }

  QueryBuilder<GirisLog, bool, QQueryOperations> icerideMiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'icerideMi');
    });
  }

  QueryBuilder<GirisLog, bool, QQueryOperations> ozelAracGoreviProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ozelAracGorevi');
    });
  }

  QueryBuilder<GirisLog, String, QQueryOperations> plakaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'plaka');
    });
  }

  QueryBuilder<GirisLog, String, QQueryOperations> sebepProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sebep');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetOzelPlakaCollection on Isar {
  IsarCollection<OzelPlaka> get ozelPlakas => this.collection();
}

const OzelPlakaSchema = CollectionSchema(
  name: r'OzelPlaka',
  id: 3491324773495003632,
  properties: {
    r'plaka': PropertySchema(
      id: 0,
      name: r'plaka',
      type: IsarType.string,
    )
  },
  estimateSize: _ozelPlakaEstimateSize,
  serialize: _ozelPlakaSerialize,
  deserialize: _ozelPlakaDeserialize,
  deserializeProp: _ozelPlakaDeserializeProp,
  idName: r'id',
  indexes: {
    r'plaka': IndexSchema(
      id: 8260672982556231383,
      name: r'plaka',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'plaka',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _ozelPlakaGetId,
  getLinks: _ozelPlakaGetLinks,
  attach: _ozelPlakaAttach,
  version: '3.1.0+1',
);

int _ozelPlakaEstimateSize(
  OzelPlaka object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.plaka.length * 3;
  return bytesCount;
}

void _ozelPlakaSerialize(
  OzelPlaka object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.plaka);
}

OzelPlaka _ozelPlakaDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = OzelPlaka();
  object.id = id;
  object.plaka = reader.readString(offsets[0]);
  return object;
}

P _ozelPlakaDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _ozelPlakaGetId(OzelPlaka object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _ozelPlakaGetLinks(OzelPlaka object) {
  return [];
}

void _ozelPlakaAttach(IsarCollection<dynamic> col, Id id, OzelPlaka object) {
  object.id = id;
}

extension OzelPlakaByIndex on IsarCollection<OzelPlaka> {
  Future<OzelPlaka?> getByPlaka(String plaka) {
    return getByIndex(r'plaka', [plaka]);
  }

  OzelPlaka? getByPlakaSync(String plaka) {
    return getByIndexSync(r'plaka', [plaka]);
  }

  Future<bool> deleteByPlaka(String plaka) {
    return deleteByIndex(r'plaka', [plaka]);
  }

  bool deleteByPlakaSync(String plaka) {
    return deleteByIndexSync(r'plaka', [plaka]);
  }

  Future<List<OzelPlaka?>> getAllByPlaka(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return getAllByIndex(r'plaka', values);
  }

  List<OzelPlaka?> getAllByPlakaSync(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'plaka', values);
  }

  Future<int> deleteAllByPlaka(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'plaka', values);
  }

  int deleteAllByPlakaSync(List<String> plakaValues) {
    final values = plakaValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'plaka', values);
  }

  Future<Id> putByPlaka(OzelPlaka object) {
    return putByIndex(r'plaka', object);
  }

  Id putByPlakaSync(OzelPlaka object, {bool saveLinks = true}) {
    return putByIndexSync(r'plaka', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByPlaka(List<OzelPlaka> objects) {
    return putAllByIndex(r'plaka', objects);
  }

  List<Id> putAllByPlakaSync(List<OzelPlaka> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'plaka', objects, saveLinks: saveLinks);
  }
}

extension OzelPlakaQueryWhereSort
    on QueryBuilder<OzelPlaka, OzelPlaka, QWhere> {
  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension OzelPlakaQueryWhere
    on QueryBuilder<OzelPlaka, OzelPlaka, QWhereClause> {
  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> plakaEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'plaka',
        value: [plaka],
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterWhereClause> plakaNotEqualTo(
      String plaka) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [plaka],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'plaka',
              lower: [],
              upper: [plaka],
              includeUpper: false,
            ));
      }
    });
  }
}

extension OzelPlakaQueryFilter
    on QueryBuilder<OzelPlaka, OzelPlaka, QFilterCondition> {
  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'plaka',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'plaka',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'plaka',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'plaka',
        value: '',
      ));
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterFilterCondition> plakaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'plaka',
        value: '',
      ));
    });
  }
}

extension OzelPlakaQueryObject
    on QueryBuilder<OzelPlaka, OzelPlaka, QFilterCondition> {}

extension OzelPlakaQueryLinks
    on QueryBuilder<OzelPlaka, OzelPlaka, QFilterCondition> {}

extension OzelPlakaQuerySortBy on QueryBuilder<OzelPlaka, OzelPlaka, QSortBy> {
  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> sortByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> sortByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }
}

extension OzelPlakaQuerySortThenBy
    on QueryBuilder<OzelPlaka, OzelPlaka, QSortThenBy> {
  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> thenByPlaka() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.asc);
    });
  }

  QueryBuilder<OzelPlaka, OzelPlaka, QAfterSortBy> thenByPlakaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'plaka', Sort.desc);
    });
  }
}

extension OzelPlakaQueryWhereDistinct
    on QueryBuilder<OzelPlaka, OzelPlaka, QDistinct> {
  QueryBuilder<OzelPlaka, OzelPlaka, QDistinct> distinctByPlaka(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'plaka', caseSensitive: caseSensitive);
    });
  }
}

extension OzelPlakaQueryProperty
    on QueryBuilder<OzelPlaka, OzelPlaka, QQueryProperty> {
  QueryBuilder<OzelPlaka, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<OzelPlaka, String, QQueryOperations> plakaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'plaka');
    });
  }
}
