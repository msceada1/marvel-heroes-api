// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_database.dart';

// ignore_for_file: type=lint
class $FavoriteHeroesTable extends FavoriteHeroes
    with TableInfo<$FavoriteHeroesTable, FavoriteHeroe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteHeroesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _heroIdMeta = const VerificationMeta('heroId');
  @override
  late final GeneratedColumn<String> heroId = GeneratedColumn<String>(
    'hero_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _powerMeta = const VerificationMeta('power');
  @override
  late final GeneratedColumn<int> power = GeneratedColumn<int>(
    'power',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intelligenceMeta = const VerificationMeta(
    'intelligence',
  );
  @override
  late final GeneratedColumn<int> intelligence = GeneratedColumn<int>(
    'intelligence',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    heroId,
    name,
    imageUrl,
    power,
    intelligence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_heroes';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteHeroe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('hero_id')) {
      context.handle(
        _heroIdMeta,
        heroId.isAcceptableOrUnknown(data['hero_id']!, _heroIdMeta),
      );
    } else if (isInserting) {
      context.missing(_heroIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('power')) {
      context.handle(
        _powerMeta,
        power.isAcceptableOrUnknown(data['power']!, _powerMeta),
      );
    }
    if (data.containsKey('intelligence')) {
      context.handle(
        _intelligenceMeta,
        intelligence.isAcceptableOrUnknown(
          data['intelligence']!,
          _intelligenceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {heroId};
  @override
  FavoriteHeroe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteHeroe(
      heroId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hero_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      power: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}power'],
      ),
      intelligence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intelligence'],
      ),
    );
  }

  @override
  $FavoriteHeroesTable createAlias(String alias) {
    return $FavoriteHeroesTable(attachedDatabase, alias);
  }
}

class FavoriteHeroe extends DataClass implements Insertable<FavoriteHeroe> {
  final String heroId;
  final String? name;
  final String? imageUrl;
  final int? power;
  final int? intelligence;
  const FavoriteHeroe({
    required this.heroId,
    this.name,
    this.imageUrl,
    this.power,
    this.intelligence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['hero_id'] = Variable<String>(heroId);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || power != null) {
      map['power'] = Variable<int>(power);
    }
    if (!nullToAbsent || intelligence != null) {
      map['intelligence'] = Variable<int>(intelligence);
    }
    return map;
  }

  FavoriteHeroesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteHeroesCompanion(
      heroId: Value(heroId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      power: power == null && nullToAbsent
          ? const Value.absent()
          : Value(power),
      intelligence: intelligence == null && nullToAbsent
          ? const Value.absent()
          : Value(intelligence),
    );
  }

  factory FavoriteHeroe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteHeroe(
      heroId: serializer.fromJson<String>(json['heroId']),
      name: serializer.fromJson<String?>(json['name']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      power: serializer.fromJson<int?>(json['power']),
      intelligence: serializer.fromJson<int?>(json['intelligence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'heroId': serializer.toJson<String>(heroId),
      'name': serializer.toJson<String?>(name),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'power': serializer.toJson<int?>(power),
      'intelligence': serializer.toJson<int?>(intelligence),
    };
  }

  FavoriteHeroe copyWith({
    String? heroId,
    Value<String?> name = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    Value<int?> power = const Value.absent(),
    Value<int?> intelligence = const Value.absent(),
  }) => FavoriteHeroe(
    heroId: heroId ?? this.heroId,
    name: name.present ? name.value : this.name,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    power: power.present ? power.value : this.power,
    intelligence: intelligence.present ? intelligence.value : this.intelligence,
  );
  FavoriteHeroe copyWithCompanion(FavoriteHeroesCompanion data) {
    return FavoriteHeroe(
      heroId: data.heroId.present ? data.heroId.value : this.heroId,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      power: data.power.present ? data.power.value : this.power,
      intelligence: data.intelligence.present
          ? data.intelligence.value
          : this.intelligence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteHeroe(')
          ..write('heroId: $heroId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('power: $power, ')
          ..write('intelligence: $intelligence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(heroId, name, imageUrl, power, intelligence);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteHeroe &&
          other.heroId == this.heroId &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.power == this.power &&
          other.intelligence == this.intelligence);
}

class FavoriteHeroesCompanion extends UpdateCompanion<FavoriteHeroe> {
  final Value<String> heroId;
  final Value<String?> name;
  final Value<String?> imageUrl;
  final Value<int?> power;
  final Value<int?> intelligence;
  final Value<int> rowid;
  const FavoriteHeroesCompanion({
    this.heroId = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.power = const Value.absent(),
    this.intelligence = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteHeroesCompanion.insert({
    required String heroId,
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.power = const Value.absent(),
    this.intelligence = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : heroId = Value(heroId);
  static Insertable<FavoriteHeroe> custom({
    Expression<String>? heroId,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<int>? power,
    Expression<int>? intelligence,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (heroId != null) 'hero_id': heroId,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (power != null) 'power': power,
      if (intelligence != null) 'intelligence': intelligence,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteHeroesCompanion copyWith({
    Value<String>? heroId,
    Value<String?>? name,
    Value<String?>? imageUrl,
    Value<int?>? power,
    Value<int?>? intelligence,
    Value<int>? rowid,
  }) {
    return FavoriteHeroesCompanion(
      heroId: heroId ?? this.heroId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      power: power ?? this.power,
      intelligence: intelligence ?? this.intelligence,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (heroId.present) {
      map['hero_id'] = Variable<String>(heroId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (power.present) {
      map['power'] = Variable<int>(power.value);
    }
    if (intelligence.present) {
      map['intelligence'] = Variable<int>(intelligence.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteHeroesCompanion(')
          ..write('heroId: $heroId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('power: $power, ')
          ..write('intelligence: $intelligence, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$FavoritesDatabase extends GeneratedDatabase {
  _$FavoritesDatabase(QueryExecutor e) : super(e);
  $FavoritesDatabaseManager get managers => $FavoritesDatabaseManager(this);
  late final $FavoriteHeroesTable favoriteHeroes = $FavoriteHeroesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoriteHeroes];
}

typedef $$FavoriteHeroesTableCreateCompanionBuilder =
    FavoriteHeroesCompanion Function({
      required String heroId,
      Value<String?> name,
      Value<String?> imageUrl,
      Value<int?> power,
      Value<int?> intelligence,
      Value<int> rowid,
    });
typedef $$FavoriteHeroesTableUpdateCompanionBuilder =
    FavoriteHeroesCompanion Function({
      Value<String> heroId,
      Value<String?> name,
      Value<String?> imageUrl,
      Value<int?> power,
      Value<int?> intelligence,
      Value<int> rowid,
    });

class $$FavoriteHeroesTableFilterComposer
    extends Composer<_$FavoritesDatabase, $FavoriteHeroesTable> {
  $$FavoriteHeroesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get heroId => $composableBuilder(
    column: $table.heroId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteHeroesTableOrderingComposer
    extends Composer<_$FavoritesDatabase, $FavoriteHeroesTable> {
  $$FavoriteHeroesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get heroId => $composableBuilder(
    column: $table.heroId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteHeroesTableAnnotationComposer
    extends Composer<_$FavoritesDatabase, $FavoriteHeroesTable> {
  $$FavoriteHeroesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get heroId =>
      $composableBuilder(column: $table.heroId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get power =>
      $composableBuilder(column: $table.power, builder: (column) => column);

  GeneratedColumn<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => column,
  );
}

class $$FavoriteHeroesTableTableManager
    extends
        RootTableManager<
          _$FavoritesDatabase,
          $FavoriteHeroesTable,
          FavoriteHeroe,
          $$FavoriteHeroesTableFilterComposer,
          $$FavoriteHeroesTableOrderingComposer,
          $$FavoriteHeroesTableAnnotationComposer,
          $$FavoriteHeroesTableCreateCompanionBuilder,
          $$FavoriteHeroesTableUpdateCompanionBuilder,
          (
            FavoriteHeroe,
            BaseReferences<
              _$FavoritesDatabase,
              $FavoriteHeroesTable,
              FavoriteHeroe
            >,
          ),
          FavoriteHeroe,
          PrefetchHooks Function()
        > {
  $$FavoriteHeroesTableTableManager(
    _$FavoritesDatabase db,
    $FavoriteHeroesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteHeroesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteHeroesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteHeroesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> heroId = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<int?> power = const Value.absent(),
                Value<int?> intelligence = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteHeroesCompanion(
                heroId: heroId,
                name: name,
                imageUrl: imageUrl,
                power: power,
                intelligence: intelligence,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String heroId,
                Value<String?> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<int?> power = const Value.absent(),
                Value<int?> intelligence = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteHeroesCompanion.insert(
                heroId: heroId,
                name: name,
                imageUrl: imageUrl,
                power: power,
                intelligence: intelligence,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoriteHeroesTable, FavoriteHeroe>(table),
                  BaseReferences<
                    _$FavoritesDatabase,
                    $FavoriteHeroesTable,
                    FavoriteHeroe
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteHeroesTableProcessedTableManager =
    ProcessedTableManager<
      _$FavoritesDatabase,
      $FavoriteHeroesTable,
      FavoriteHeroe,
      $$FavoriteHeroesTableFilterComposer,
      $$FavoriteHeroesTableOrderingComposer,
      $$FavoriteHeroesTableAnnotationComposer,
      $$FavoriteHeroesTableCreateCompanionBuilder,
      $$FavoriteHeroesTableUpdateCompanionBuilder,
      (
        FavoriteHeroe,
        BaseReferences<
          _$FavoritesDatabase,
          $FavoriteHeroesTable,
          FavoriteHeroe
        >,
      ),
      FavoriteHeroe,
      PrefetchHooks Function()
    >;

class $FavoritesDatabaseManager {
  final _$FavoritesDatabase _db;
  $FavoritesDatabaseManager(this._db);
  $$FavoriteHeroesTableTableManager get favoriteHeroes =>
      $$FavoriteHeroesTableTableManager(_db, _db.favoriteHeroes);
}
