// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BpRecordsTable extends BpRecords
    with TableInfo<$BpRecordsTable, BpRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BpRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dataDtMeta = const VerificationMeta('dataDt');
  @override
  late final GeneratedColumn<DateTime> dataDt = GeneratedColumn<DateTime>(
    'data_dt',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highMeta = const VerificationMeta('high');
  @override
  late final GeneratedColumn<int> high = GeneratedColumn<int>(
    'high',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lowMeta = const VerificationMeta('low');
  @override
  late final GeneratedColumn<int> low = GeneratedColumn<int>(
    'low',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pulseMeta = const VerificationMeta('pulse');
  @override
  late final GeneratedColumn<int> pulse = GeneratedColumn<int>(
    'pulse',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
    'memo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _measurementTypeMeta = const VerificationMeta(
    'measurementType',
  );
  @override
  late final GeneratedColumn<int> measurementType = GeneratedColumn<int>(
    'measurement_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dataDt,
    high,
    low,
    pulse,
    memo,
    measurementType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bp_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BpRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('data_dt')) {
      context.handle(
        _dataDtMeta,
        dataDt.isAcceptableOrUnknown(data['data_dt']!, _dataDtMeta),
      );
    } else if (isInserting) {
      context.missing(_dataDtMeta);
    }
    if (data.containsKey('high')) {
      context.handle(
        _highMeta,
        high.isAcceptableOrUnknown(data['high']!, _highMeta),
      );
    } else if (isInserting) {
      context.missing(_highMeta);
    }
    if (data.containsKey('low')) {
      context.handle(
        _lowMeta,
        low.isAcceptableOrUnknown(data['low']!, _lowMeta),
      );
    } else if (isInserting) {
      context.missing(_lowMeta);
    }
    if (data.containsKey('pulse')) {
      context.handle(
        _pulseMeta,
        pulse.isAcceptableOrUnknown(data['pulse']!, _pulseMeta),
      );
    } else if (isInserting) {
      context.missing(_pulseMeta);
    }
    if (data.containsKey('memo')) {
      context.handle(
        _memoMeta,
        memo.isAcceptableOrUnknown(data['memo']!, _memoMeta),
      );
    }
    if (data.containsKey('measurement_type')) {
      context.handle(
        _measurementTypeMeta,
        measurementType.isAcceptableOrUnknown(
          data['measurement_type']!,
          _measurementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dataDt};
  @override
  BpRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BpRecord(
      dataDt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_dt'],
      )!,
      high: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}high'],
      )!,
      low: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}low'],
      )!,
      pulse: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pulse'],
      )!,
      memo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memo'],
      )!,
      measurementType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measurement_type'],
      )!,
    );
  }

  @override
  $BpRecordsTable createAlias(String alias) {
    return $BpRecordsTable(attachedDatabase, alias);
  }
}

class BpRecord extends DataClass implements Insertable<BpRecord> {
  final DateTime dataDt;
  final int high;
  final int low;
  final int pulse;
  final String memo;
  final int measurementType;
  const BpRecord({
    required this.dataDt,
    required this.high,
    required this.low,
    required this.pulse,
    required this.memo,
    required this.measurementType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['data_dt'] = Variable<DateTime>(dataDt);
    map['high'] = Variable<int>(high);
    map['low'] = Variable<int>(low);
    map['pulse'] = Variable<int>(pulse);
    map['memo'] = Variable<String>(memo);
    map['measurement_type'] = Variable<int>(measurementType);
    return map;
  }

  BpRecordsCompanion toCompanion(bool nullToAbsent) {
    return BpRecordsCompanion(
      dataDt: Value(dataDt),
      high: Value(high),
      low: Value(low),
      pulse: Value(pulse),
      memo: Value(memo),
      measurementType: Value(measurementType),
    );
  }

  factory BpRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BpRecord(
      dataDt: serializer.fromJson<DateTime>(json['dataDt']),
      high: serializer.fromJson<int>(json['high']),
      low: serializer.fromJson<int>(json['low']),
      pulse: serializer.fromJson<int>(json['pulse']),
      memo: serializer.fromJson<String>(json['memo']),
      measurementType: serializer.fromJson<int>(json['measurementType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dataDt': serializer.toJson<DateTime>(dataDt),
      'high': serializer.toJson<int>(high),
      'low': serializer.toJson<int>(low),
      'pulse': serializer.toJson<int>(pulse),
      'memo': serializer.toJson<String>(memo),
      'measurementType': serializer.toJson<int>(measurementType),
    };
  }

  BpRecord copyWith({
    DateTime? dataDt,
    int? high,
    int? low,
    int? pulse,
    String? memo,
    int? measurementType,
  }) => BpRecord(
    dataDt: dataDt ?? this.dataDt,
    high: high ?? this.high,
    low: low ?? this.low,
    pulse: pulse ?? this.pulse,
    memo: memo ?? this.memo,
    measurementType: measurementType ?? this.measurementType,
  );
  BpRecord copyWithCompanion(BpRecordsCompanion data) {
    return BpRecord(
      dataDt: data.dataDt.present ? data.dataDt.value : this.dataDt,
      high: data.high.present ? data.high.value : this.high,
      low: data.low.present ? data.low.value : this.low,
      pulse: data.pulse.present ? data.pulse.value : this.pulse,
      memo: data.memo.present ? data.memo.value : this.memo,
      measurementType: data.measurementType.present
          ? data.measurementType.value
          : this.measurementType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BpRecord(')
          ..write('dataDt: $dataDt, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('pulse: $pulse, ')
          ..write('memo: $memo, ')
          ..write('measurementType: $measurementType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dataDt, high, low, pulse, memo, measurementType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BpRecord &&
          other.dataDt == this.dataDt &&
          other.high == this.high &&
          other.low == this.low &&
          other.pulse == this.pulse &&
          other.memo == this.memo &&
          other.measurementType == this.measurementType);
}

class BpRecordsCompanion extends UpdateCompanion<BpRecord> {
  final Value<DateTime> dataDt;
  final Value<int> high;
  final Value<int> low;
  final Value<int> pulse;
  final Value<String> memo;
  final Value<int> measurementType;
  final Value<int> rowid;
  const BpRecordsCompanion({
    this.dataDt = const Value.absent(),
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    this.pulse = const Value.absent(),
    this.memo = const Value.absent(),
    this.measurementType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BpRecordsCompanion.insert({
    required DateTime dataDt,
    required int high,
    required int low,
    required int pulse,
    this.memo = const Value.absent(),
    required int measurementType,
    this.rowid = const Value.absent(),
  }) : dataDt = Value(dataDt),
       high = Value(high),
       low = Value(low),
       pulse = Value(pulse),
       measurementType = Value(measurementType);
  static Insertable<BpRecord> custom({
    Expression<DateTime>? dataDt,
    Expression<int>? high,
    Expression<int>? low,
    Expression<int>? pulse,
    Expression<String>? memo,
    Expression<int>? measurementType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dataDt != null) 'data_dt': dataDt,
      if (high != null) 'high': high,
      if (low != null) 'low': low,
      if (pulse != null) 'pulse': pulse,
      if (memo != null) 'memo': memo,
      if (measurementType != null) 'measurement_type': measurementType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BpRecordsCompanion copyWith({
    Value<DateTime>? dataDt,
    Value<int>? high,
    Value<int>? low,
    Value<int>? pulse,
    Value<String>? memo,
    Value<int>? measurementType,
    Value<int>? rowid,
  }) {
    return BpRecordsCompanion(
      dataDt: dataDt ?? this.dataDt,
      high: high ?? this.high,
      low: low ?? this.low,
      pulse: pulse ?? this.pulse,
      memo: memo ?? this.memo,
      measurementType: measurementType ?? this.measurementType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dataDt.present) {
      map['data_dt'] = Variable<DateTime>(dataDt.value);
    }
    if (high.present) {
      map['high'] = Variable<int>(high.value);
    }
    if (low.present) {
      map['low'] = Variable<int>(low.value);
    }
    if (pulse.present) {
      map['pulse'] = Variable<int>(pulse.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (measurementType.present) {
      map['measurement_type'] = Variable<int>(measurementType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BpRecordsCompanion(')
          ..write('dataDt: $dataDt, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('pulse: $pulse, ')
          ..write('memo: $memo, ')
          ..write('measurementType: $measurementType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BpRecordsTable bpRecords = $BpRecordsTable(this);
  late final BpDao bpDao = BpDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [bpRecords];
}

typedef $$BpRecordsTableCreateCompanionBuilder =
    BpRecordsCompanion Function({
      required DateTime dataDt,
      required int high,
      required int low,
      required int pulse,
      Value<String> memo,
      required int measurementType,
      Value<int> rowid,
    });
typedef $$BpRecordsTableUpdateCompanionBuilder =
    BpRecordsCompanion Function({
      Value<DateTime> dataDt,
      Value<int> high,
      Value<int> low,
      Value<int> pulse,
      Value<String> memo,
      Value<int> measurementType,
      Value<int> rowid,
    });

class $$BpRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BpRecordsTable> {
  $$BpRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get dataDt => $composableBuilder(
    column: $table.dataDt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pulse => $composableBuilder(
    column: $table.pulse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BpRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BpRecordsTable> {
  $$BpRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get dataDt => $composableBuilder(
    column: $table.dataDt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pulse => $composableBuilder(
    column: $table.pulse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BpRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BpRecordsTable> {
  $$BpRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get dataDt =>
      $composableBuilder(column: $table.dataDt, builder: (column) => column);

  GeneratedColumn<int> get high =>
      $composableBuilder(column: $table.high, builder: (column) => column);

  GeneratedColumn<int> get low =>
      $composableBuilder(column: $table.low, builder: (column) => column);

  GeneratedColumn<int> get pulse =>
      $composableBuilder(column: $table.pulse, builder: (column) => column);

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<int> get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => column,
  );
}

class $$BpRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BpRecordsTable,
          BpRecord,
          $$BpRecordsTableFilterComposer,
          $$BpRecordsTableOrderingComposer,
          $$BpRecordsTableAnnotationComposer,
          $$BpRecordsTableCreateCompanionBuilder,
          $$BpRecordsTableUpdateCompanionBuilder,
          (BpRecord, BaseReferences<_$AppDatabase, $BpRecordsTable, BpRecord>),
          BpRecord,
          PrefetchHooks Function()
        > {
  $$BpRecordsTableTableManager(_$AppDatabase db, $BpRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BpRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BpRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BpRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> dataDt = const Value.absent(),
                Value<int> high = const Value.absent(),
                Value<int> low = const Value.absent(),
                Value<int> pulse = const Value.absent(),
                Value<String> memo = const Value.absent(),
                Value<int> measurementType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BpRecordsCompanion(
                dataDt: dataDt,
                high: high,
                low: low,
                pulse: pulse,
                memo: memo,
                measurementType: measurementType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime dataDt,
                required int high,
                required int low,
                required int pulse,
                Value<String> memo = const Value.absent(),
                required int measurementType,
                Value<int> rowid = const Value.absent(),
              }) => BpRecordsCompanion.insert(
                dataDt: dataDt,
                high: high,
                low: low,
                pulse: pulse,
                memo: memo,
                measurementType: measurementType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BpRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BpRecordsTable,
      BpRecord,
      $$BpRecordsTableFilterComposer,
      $$BpRecordsTableOrderingComposer,
      $$BpRecordsTableAnnotationComposer,
      $$BpRecordsTableCreateCompanionBuilder,
      $$BpRecordsTableUpdateCompanionBuilder,
      (BpRecord, BaseReferences<_$AppDatabase, $BpRecordsTable, BpRecord>),
      BpRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BpRecordsTableTableManager get bpRecords =>
      $$BpRecordsTableTableManager(_db, _db.bpRecords);
}
