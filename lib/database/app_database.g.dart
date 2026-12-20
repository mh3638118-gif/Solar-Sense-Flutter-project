// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ApplianceEntriesTable extends ApplianceEntries
    with TableInfo<$ApplianceEntriesTable, ApplianceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApplianceEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _wattsMeta = const VerificationMeta('watts');
  @override
  late final GeneratedColumn<double> watts = GeneratedColumn<double>(
      'watts', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _hoursPerDayMeta =
      const VerificationMeta('hoursPerDay');
  @override
  late final GeneratedColumn<double> hoursPerDay = GeneratedColumn<double>(
      'hours_per_day', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isOnMeta = const VerificationMeta('isOn');
  @override
  late final GeneratedColumn<bool> isOn = GeneratedColumn<bool>(
      'is_on', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_on" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [id, name, watts, hoursPerDay, isOn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appliance_entries';
  @override
  VerificationContext validateIntegrity(Insertable<ApplianceEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('watts')) {
      context.handle(
          _wattsMeta, watts.isAcceptableOrUnknown(data['watts']!, _wattsMeta));
    } else if (isInserting) {
      context.missing(_wattsMeta);
    }
    if (data.containsKey('hours_per_day')) {
      context.handle(
          _hoursPerDayMeta,
          hoursPerDay.isAcceptableOrUnknown(
              data['hours_per_day']!, _hoursPerDayMeta));
    } else if (isInserting) {
      context.missing(_hoursPerDayMeta);
    }
    if (data.containsKey('is_on')) {
      context.handle(
          _isOnMeta, isOn.isAcceptableOrUnknown(data['is_on']!, _isOnMeta));
    } else if (isInserting) {
      context.missing(_isOnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApplianceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApplianceEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      watts: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}watts'])!,
      hoursPerDay: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}hours_per_day'])!,
      isOn: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_on'])!,
    );
  }

  @override
  $ApplianceEntriesTable createAlias(String alias) {
    return $ApplianceEntriesTable(attachedDatabase, alias);
  }
}

class ApplianceEntry extends DataClass implements Insertable<ApplianceEntry> {
  final String id;
  final String name;
  final double watts;
  final double hoursPerDay;
  final bool isOn;
  const ApplianceEntry(
      {required this.id,
      required this.name,
      required this.watts,
      required this.hoursPerDay,
      required this.isOn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['watts'] = Variable<double>(watts);
    map['hours_per_day'] = Variable<double>(hoursPerDay);
    map['is_on'] = Variable<bool>(isOn);
    return map;
  }

  ApplianceEntriesCompanion toCompanion(bool nullToAbsent) {
    return ApplianceEntriesCompanion(
      id: Value(id),
      name: Value(name),
      watts: Value(watts),
      hoursPerDay: Value(hoursPerDay),
      isOn: Value(isOn),
    );
  }

  factory ApplianceEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApplianceEntry(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      watts: serializer.fromJson<double>(json['watts']),
      hoursPerDay: serializer.fromJson<double>(json['hoursPerDay']),
      isOn: serializer.fromJson<bool>(json['isOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'watts': serializer.toJson<double>(watts),
      'hoursPerDay': serializer.toJson<double>(hoursPerDay),
      'isOn': serializer.toJson<bool>(isOn),
    };
  }

  ApplianceEntry copyWith(
          {String? id,
          String? name,
          double? watts,
          double? hoursPerDay,
          bool? isOn}) =>
      ApplianceEntry(
        id: id ?? this.id,
        name: name ?? this.name,
        watts: watts ?? this.watts,
        hoursPerDay: hoursPerDay ?? this.hoursPerDay,
        isOn: isOn ?? this.isOn,
      );
  ApplianceEntry copyWithCompanion(ApplianceEntriesCompanion data) {
    return ApplianceEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      watts: data.watts.present ? data.watts.value : this.watts,
      hoursPerDay:
          data.hoursPerDay.present ? data.hoursPerDay.value : this.hoursPerDay,
      isOn: data.isOn.present ? data.isOn.value : this.isOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApplianceEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('watts: $watts, ')
          ..write('hoursPerDay: $hoursPerDay, ')
          ..write('isOn: $isOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, watts, hoursPerDay, isOn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApplianceEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.watts == this.watts &&
          other.hoursPerDay == this.hoursPerDay &&
          other.isOn == this.isOn);
}

class ApplianceEntriesCompanion extends UpdateCompanion<ApplianceEntry> {
  final Value<String> id;
  final Value<String> name;
  final Value<double> watts;
  final Value<double> hoursPerDay;
  final Value<bool> isOn;
  final Value<int> rowid;
  const ApplianceEntriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.watts = const Value.absent(),
    this.hoursPerDay = const Value.absent(),
    this.isOn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ApplianceEntriesCompanion.insert({
    required String id,
    required String name,
    required double watts,
    required double hoursPerDay,
    required bool isOn,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        watts = Value(watts),
        hoursPerDay = Value(hoursPerDay),
        isOn = Value(isOn);
  static Insertable<ApplianceEntry> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<double>? watts,
    Expression<double>? hoursPerDay,
    Expression<bool>? isOn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (watts != null) 'watts': watts,
      if (hoursPerDay != null) 'hours_per_day': hoursPerDay,
      if (isOn != null) 'is_on': isOn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ApplianceEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<double>? watts,
      Value<double>? hoursPerDay,
      Value<bool>? isOn,
      Value<int>? rowid}) {
    return ApplianceEntriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      watts: watts ?? this.watts,
      hoursPerDay: hoursPerDay ?? this.hoursPerDay,
      isOn: isOn ?? this.isOn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (watts.present) {
      map['watts'] = Variable<double>(watts.value);
    }
    if (hoursPerDay.present) {
      map['hours_per_day'] = Variable<double>(hoursPerDay.value);
    }
    if (isOn.present) {
      map['is_on'] = Variable<bool>(isOn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApplianceEntriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('watts: $watts, ')
          ..write('hoursPerDay: $hoursPerDay, ')
          ..write('isOn: $isOn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillEntriesTable extends BillEntries
    with TableInfo<$BillEntriesTable, BillEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitsMeta = const VerificationMeta('units');
  @override
  late final GeneratedColumn<double> units = GeneratedColumn<double>(
      'units', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _ratePerUnitMeta =
      const VerificationMeta('ratePerUnit');
  @override
  late final GeneratedColumn<double> ratePerUnit = GeneratedColumn<double>(
      'rate_per_unit', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, units, ratePerUnit, totalAmount, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bill_entries';
  @override
  VerificationContext validateIntegrity(Insertable<BillEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('units')) {
      context.handle(
          _unitsMeta, units.isAcceptableOrUnknown(data['units']!, _unitsMeta));
    } else if (isInserting) {
      context.missing(_unitsMeta);
    }
    if (data.containsKey('rate_per_unit')) {
      context.handle(
          _ratePerUnitMeta,
          ratePerUnit.isAcceptableOrUnknown(
              data['rate_per_unit']!, _ratePerUnitMeta));
    } else if (isInserting) {
      context.missing(_ratePerUnitMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BillEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BillEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      units: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}units'])!,
      ratePerUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate_per_unit'])!,
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
    );
  }

  @override
  $BillEntriesTable createAlias(String alias) {
    return $BillEntriesTable(attachedDatabase, alias);
  }
}

class BillEntry extends DataClass implements Insertable<BillEntry> {
  final String id;
  final double units;
  final double ratePerUnit;
  final double totalAmount;
  final DateTime date;
  const BillEntry(
      {required this.id,
      required this.units,
      required this.ratePerUnit,
      required this.totalAmount,
      required this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['units'] = Variable<double>(units);
    map['rate_per_unit'] = Variable<double>(ratePerUnit);
    map['total_amount'] = Variable<double>(totalAmount);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  BillEntriesCompanion toCompanion(bool nullToAbsent) {
    return BillEntriesCompanion(
      id: Value(id),
      units: Value(units),
      ratePerUnit: Value(ratePerUnit),
      totalAmount: Value(totalAmount),
      date: Value(date),
    );
  }

  factory BillEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BillEntry(
      id: serializer.fromJson<String>(json['id']),
      units: serializer.fromJson<double>(json['units']),
      ratePerUnit: serializer.fromJson<double>(json['ratePerUnit']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'units': serializer.toJson<double>(units),
      'ratePerUnit': serializer.toJson<double>(ratePerUnit),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  BillEntry copyWith(
          {String? id,
          double? units,
          double? ratePerUnit,
          double? totalAmount,
          DateTime? date}) =>
      BillEntry(
        id: id ?? this.id,
        units: units ?? this.units,
        ratePerUnit: ratePerUnit ?? this.ratePerUnit,
        totalAmount: totalAmount ?? this.totalAmount,
        date: date ?? this.date,
      );
  BillEntry copyWithCompanion(BillEntriesCompanion data) {
    return BillEntry(
      id: data.id.present ? data.id.value : this.id,
      units: data.units.present ? data.units.value : this.units,
      ratePerUnit:
          data.ratePerUnit.present ? data.ratePerUnit.value : this.ratePerUnit,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BillEntry(')
          ..write('id: $id, ')
          ..write('units: $units, ')
          ..write('ratePerUnit: $ratePerUnit, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, units, ratePerUnit, totalAmount, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BillEntry &&
          other.id == this.id &&
          other.units == this.units &&
          other.ratePerUnit == this.ratePerUnit &&
          other.totalAmount == this.totalAmount &&
          other.date == this.date);
}

class BillEntriesCompanion extends UpdateCompanion<BillEntry> {
  final Value<String> id;
  final Value<double> units;
  final Value<double> ratePerUnit;
  final Value<double> totalAmount;
  final Value<DateTime> date;
  final Value<int> rowid;
  const BillEntriesCompanion({
    this.id = const Value.absent(),
    this.units = const Value.absent(),
    this.ratePerUnit = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillEntriesCompanion.insert({
    required String id,
    required double units,
    required double ratePerUnit,
    required double totalAmount,
    required DateTime date,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        units = Value(units),
        ratePerUnit = Value(ratePerUnit),
        totalAmount = Value(totalAmount),
        date = Value(date);
  static Insertable<BillEntry> custom({
    Expression<String>? id,
    Expression<double>? units,
    Expression<double>? ratePerUnit,
    Expression<double>? totalAmount,
    Expression<DateTime>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (units != null) 'units': units,
      if (ratePerUnit != null) 'rate_per_unit': ratePerUnit,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillEntriesCompanion copyWith(
      {Value<String>? id,
      Value<double>? units,
      Value<double>? ratePerUnit,
      Value<double>? totalAmount,
      Value<DateTime>? date,
      Value<int>? rowid}) {
    return BillEntriesCompanion(
      id: id ?? this.id,
      units: units ?? this.units,
      ratePerUnit: ratePerUnit ?? this.ratePerUnit,
      totalAmount: totalAmount ?? this.totalAmount,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (units.present) {
      map['units'] = Variable<double>(units.value);
    }
    if (ratePerUnit.present) {
      map['rate_per_unit'] = Variable<double>(ratePerUnit.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillEntriesCompanion(')
          ..write('id: $id, ')
          ..write('units: $units, ')
          ..write('ratePerUnit: $ratePerUnit, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutageEntriesTable extends OutageEntries
    with TableInfo<$OutageEntriesTable, OutageEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutageEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, startTime, endTime];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outage_entries';
  @override
  VerificationContext validateIntegrity(Insertable<OutageEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutageEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutageEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time'])!,
    );
  }

  @override
  $OutageEntriesTable createAlias(String alias) {
    return $OutageEntriesTable(attachedDatabase, alias);
  }
}

class OutageEntry extends DataClass implements Insertable<OutageEntry> {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  const OutageEntry(
      {required this.id, required this.startTime, required this.endTime});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    return map;
  }

  OutageEntriesCompanion toCompanion(bool nullToAbsent) {
    return OutageEntriesCompanion(
      id: Value(id),
      startTime: Value(startTime),
      endTime: Value(endTime),
    );
  }

  factory OutageEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutageEntry(
      id: serializer.fromJson<String>(json['id']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
    };
  }

  OutageEntry copyWith({String? id, DateTime? startTime, DateTime? endTime}) =>
      OutageEntry(
        id: id ?? this.id,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
      );
  OutageEntry copyWithCompanion(OutageEntriesCompanion data) {
    return OutageEntry(
      id: data.id.present ? data.id.value : this.id,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutageEntry(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startTime, endTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutageEntry &&
          other.id == this.id &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime);
}

class OutageEntriesCompanion extends UpdateCompanion<OutageEntry> {
  final Value<String> id;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<int> rowid;
  const OutageEntriesCompanion({
    this.id = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutageEntriesCompanion.insert({
    required String id,
    required DateTime startTime,
    required DateTime endTime,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startTime = Value(startTime),
        endTime = Value(endTime);
  static Insertable<OutageEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutageEntriesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? startTime,
      Value<DateTime>? endTime,
      Value<int>? rowid}) {
    return OutageEntriesCompanion(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutageEntriesCompanion(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderEntriesTable extends ReminderEntries
    with TableInfo<$ReminderEntriesTable, ReminderEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, title, description, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_entries';
  @override
  VerificationContext validateIntegrity(Insertable<ReminderEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
    );
  }

  @override
  $ReminderEntriesTable createAlias(String alias) {
    return $ReminderEntriesTable(attachedDatabase, alias);
  }
}

class ReminderEntry extends DataClass implements Insertable<ReminderEntry> {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  const ReminderEntry(
      {required this.id,
      required this.title,
      required this.description,
      required this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  ReminderEntriesCompanion toCompanion(bool nullToAbsent) {
    return ReminderEntriesCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      date: Value(date),
    );
  }

  factory ReminderEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  ReminderEntry copyWith(
          {String? id, String? title, String? description, DateTime? date}) =>
      ReminderEntry(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        date: date ?? this.date,
      );
  ReminderEntry copyWithCompanion(ReminderEntriesCompanion data) {
    return ReminderEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.date == this.date);
}

class ReminderEntriesCompanion extends UpdateCompanion<ReminderEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime> date;
  final Value<int> rowid;
  const ReminderEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderEntriesCompanion.insert({
    required String id,
    required String title,
    required String description,
    required DateTime date,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        description = Value(description),
        date = Value(date);
  static Insertable<ReminderEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? description,
      Value<DateTime>? date,
      Value<int>? rowid}) {
    return ReminderEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InverterLogEntriesTable extends InverterLogEntries
    with TableInfo<$InverterLogEntriesTable, InverterLogEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InverterLogEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _gridVoltageMeta =
      const VerificationMeta('gridVoltage');
  @override
  late final GeneratedColumn<double> gridVoltage = GeneratedColumn<double>(
      'grid_voltage', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _gridFrequencyMeta =
      const VerificationMeta('gridFrequency');
  @override
  late final GeneratedColumn<double> gridFrequency = GeneratedColumn<double>(
      'grid_frequency', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _acOutputVoltageMeta =
      const VerificationMeta('acOutputVoltage');
  @override
  late final GeneratedColumn<double> acOutputVoltage = GeneratedColumn<double>(
      'ac_output_voltage', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _acOutputFrequencyMeta =
      const VerificationMeta('acOutputFrequency');
  @override
  late final GeneratedColumn<double> acOutputFrequency =
      GeneratedColumn<double>('ac_output_frequency', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _outputApparentPowerMeta =
      const VerificationMeta('outputApparentPower');
  @override
  late final GeneratedColumn<double> outputApparentPower =
      GeneratedColumn<double>('output_apparent_power', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _outputActivePowerMeta =
      const VerificationMeta('outputActivePower');
  @override
  late final GeneratedColumn<double> outputActivePower =
      GeneratedColumn<double>('output_active_power', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _loadPercentMeta =
      const VerificationMeta('loadPercent');
  @override
  late final GeneratedColumn<double> loadPercent = GeneratedColumn<double>(
      'load_percent', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _busVoltageMeta =
      const VerificationMeta('busVoltage');
  @override
  late final GeneratedColumn<double> busVoltage = GeneratedColumn<double>(
      'bus_voltage', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _batteryVoltageMeta =
      const VerificationMeta('batteryVoltage');
  @override
  late final GeneratedColumn<double> batteryVoltage = GeneratedColumn<double>(
      'battery_voltage', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _batteryChargeCurrentMeta =
      const VerificationMeta('batteryChargeCurrent');
  @override
  late final GeneratedColumn<double> batteryChargeCurrent =
      GeneratedColumn<double>('battery_charge_current', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _batteryCapacityMeta =
      const VerificationMeta('batteryCapacity');
  @override
  late final GeneratedColumn<double> batteryCapacity = GeneratedColumn<double>(
      'battery_capacity', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _heatsinkTempMeta =
      const VerificationMeta('heatsinkTemp');
  @override
  late final GeneratedColumn<double> heatsinkTemp = GeneratedColumn<double>(
      'heatsink_temp', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _pvInputCurrentMeta =
      const VerificationMeta('pvInputCurrent');
  @override
  late final GeneratedColumn<double> pvInputCurrent = GeneratedColumn<double>(
      'pv_input_current', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _pvInputVoltageMeta =
      const VerificationMeta('pvInputVoltage');
  @override
  late final GeneratedColumn<double> pvInputVoltage = GeneratedColumn<double>(
      'pv_input_voltage', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _batteryVoltageSccMeta =
      const VerificationMeta('batteryVoltageScc');
  @override
  late final GeneratedColumn<double> batteryVoltageScc =
      GeneratedColumn<double>('battery_voltage_scc', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _batteryDischargeCurrentMeta =
      const VerificationMeta('batteryDischargeCurrent');
  @override
  late final GeneratedColumn<double> batteryDischargeCurrent =
      GeneratedColumn<double>('battery_discharge_current', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _statusBitsMeta =
      const VerificationMeta('statusBits');
  @override
  late final GeneratedColumn<String> statusBits = GeneratedColumn<String>(
      'status_bits', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pvChargingPowerMeta =
      const VerificationMeta('pvChargingPower');
  @override
  late final GeneratedColumn<double> pvChargingPower = GeneratedColumn<double>(
      'pv_charging_power', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _operatingModeMeta =
      const VerificationMeta('operatingMode');
  @override
  late final GeneratedColumn<String> operatingMode = GeneratedColumn<String>(
      'operating_mode', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _warningsMeta =
      const VerificationMeta('warnings');
  @override
  late final GeneratedColumn<String> warnings = GeneratedColumn<String>(
      'warnings', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rawResponseMeta =
      const VerificationMeta('rawResponse');
  @override
  late final GeneratedColumn<String> rawResponse = GeneratedColumn<String>(
      'raw_response', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordedAt,
        gridVoltage,
        gridFrequency,
        acOutputVoltage,
        acOutputFrequency,
        outputApparentPower,
        outputActivePower,
        loadPercent,
        busVoltage,
        batteryVoltage,
        batteryChargeCurrent,
        batteryCapacity,
        heatsinkTemp,
        pvInputCurrent,
        pvInputVoltage,
        batteryVoltageScc,
        batteryDischargeCurrent,
        statusBits,
        pvChargingPower,
        operatingMode,
        warnings,
        rawResponse
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inverter_log_entries';
  @override
  VerificationContext validateIntegrity(Insertable<InverterLogEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('grid_voltage')) {
      context.handle(
          _gridVoltageMeta,
          gridVoltage.isAcceptableOrUnknown(
              data['grid_voltage']!, _gridVoltageMeta));
    }
    if (data.containsKey('grid_frequency')) {
      context.handle(
          _gridFrequencyMeta,
          gridFrequency.isAcceptableOrUnknown(
              data['grid_frequency']!, _gridFrequencyMeta));
    }
    if (data.containsKey('ac_output_voltage')) {
      context.handle(
          _acOutputVoltageMeta,
          acOutputVoltage.isAcceptableOrUnknown(
              data['ac_output_voltage']!, _acOutputVoltageMeta));
    }
    if (data.containsKey('ac_output_frequency')) {
      context.handle(
          _acOutputFrequencyMeta,
          acOutputFrequency.isAcceptableOrUnknown(
              data['ac_output_frequency']!, _acOutputFrequencyMeta));
    }
    if (data.containsKey('output_apparent_power')) {
      context.handle(
          _outputApparentPowerMeta,
          outputApparentPower.isAcceptableOrUnknown(
              data['output_apparent_power']!, _outputApparentPowerMeta));
    }
    if (data.containsKey('output_active_power')) {
      context.handle(
          _outputActivePowerMeta,
          outputActivePower.isAcceptableOrUnknown(
              data['output_active_power']!, _outputActivePowerMeta));
    }
    if (data.containsKey('load_percent')) {
      context.handle(
          _loadPercentMeta,
          loadPercent.isAcceptableOrUnknown(
              data['load_percent']!, _loadPercentMeta));
    }
    if (data.containsKey('bus_voltage')) {
      context.handle(
          _busVoltageMeta,
          busVoltage.isAcceptableOrUnknown(
              data['bus_voltage']!, _busVoltageMeta));
    }
    if (data.containsKey('battery_voltage')) {
      context.handle(
          _batteryVoltageMeta,
          batteryVoltage.isAcceptableOrUnknown(
              data['battery_voltage']!, _batteryVoltageMeta));
    }
    if (data.containsKey('battery_charge_current')) {
      context.handle(
          _batteryChargeCurrentMeta,
          batteryChargeCurrent.isAcceptableOrUnknown(
              data['battery_charge_current']!, _batteryChargeCurrentMeta));
    }
    if (data.containsKey('battery_capacity')) {
      context.handle(
          _batteryCapacityMeta,
          batteryCapacity.isAcceptableOrUnknown(
              data['battery_capacity']!, _batteryCapacityMeta));
    }
    if (data.containsKey('heatsink_temp')) {
      context.handle(
          _heatsinkTempMeta,
          heatsinkTemp.isAcceptableOrUnknown(
              data['heatsink_temp']!, _heatsinkTempMeta));
    }
    if (data.containsKey('pv_input_current')) {
      context.handle(
          _pvInputCurrentMeta,
          pvInputCurrent.isAcceptableOrUnknown(
              data['pv_input_current']!, _pvInputCurrentMeta));
    }
    if (data.containsKey('pv_input_voltage')) {
      context.handle(
          _pvInputVoltageMeta,
          pvInputVoltage.isAcceptableOrUnknown(
              data['pv_input_voltage']!, _pvInputVoltageMeta));
    }
    if (data.containsKey('battery_voltage_scc')) {
      context.handle(
          _batteryVoltageSccMeta,
          batteryVoltageScc.isAcceptableOrUnknown(
              data['battery_voltage_scc']!, _batteryVoltageSccMeta));
    }
    if (data.containsKey('battery_discharge_current')) {
      context.handle(
          _batteryDischargeCurrentMeta,
          batteryDischargeCurrent.isAcceptableOrUnknown(
              data['battery_discharge_current']!,
              _batteryDischargeCurrentMeta));
    }
    if (data.containsKey('status_bits')) {
      context.handle(
          _statusBitsMeta,
          statusBits.isAcceptableOrUnknown(
              data['status_bits']!, _statusBitsMeta));
    }
    if (data.containsKey('pv_charging_power')) {
      context.handle(
          _pvChargingPowerMeta,
          pvChargingPower.isAcceptableOrUnknown(
              data['pv_charging_power']!, _pvChargingPowerMeta));
    }
    if (data.containsKey('operating_mode')) {
      context.handle(
          _operatingModeMeta,
          operatingMode.isAcceptableOrUnknown(
              data['operating_mode']!, _operatingModeMeta));
    }
    if (data.containsKey('warnings')) {
      context.handle(_warningsMeta,
          warnings.isAcceptableOrUnknown(data['warnings']!, _warningsMeta));
    }
    if (data.containsKey('raw_response')) {
      context.handle(
          _rawResponseMeta,
          rawResponse.isAcceptableOrUnknown(
              data['raw_response']!, _rawResponseMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InverterLogEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InverterLogEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      gridVoltage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}grid_voltage']),
      gridFrequency: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}grid_frequency']),
      acOutputVoltage: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}ac_output_voltage']),
      acOutputFrequency: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}ac_output_frequency']),
      outputApparentPower: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}output_apparent_power']),
      outputActivePower: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}output_active_power']),
      loadPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}load_percent']),
      busVoltage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}bus_voltage']),
      batteryVoltage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}battery_voltage']),
      batteryChargeCurrent: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}battery_charge_current']),
      batteryCapacity: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}battery_capacity']),
      heatsinkTemp: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}heatsink_temp']),
      pvInputCurrent: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}pv_input_current']),
      pvInputVoltage: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}pv_input_voltage']),
      batteryVoltageScc: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}battery_voltage_scc']),
      batteryDischargeCurrent: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}battery_discharge_current']),
      statusBits: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status_bits']),
      pvChargingPower: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}pv_charging_power']),
      operatingMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operating_mode']),
      warnings: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}warnings']),
      rawResponse: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}raw_response']),
    );
  }

  @override
  $InverterLogEntriesTable createAlias(String alias) {
    return $InverterLogEntriesTable(attachedDatabase, alias);
  }
}

class InverterLogEntry extends DataClass
    implements Insertable<InverterLogEntry> {
  final String id;
  final DateTime recordedAt;
  final double? gridVoltage;
  final double? gridFrequency;
  final double? acOutputVoltage;
  final double? acOutputFrequency;
  final double? outputApparentPower;
  final double? outputActivePower;
  final double? loadPercent;
  final double? busVoltage;
  final double? batteryVoltage;
  final double? batteryChargeCurrent;
  final double? batteryCapacity;
  final double? heatsinkTemp;
  final double? pvInputCurrent;
  final double? pvInputVoltage;
  final double? batteryVoltageScc;
  final double? batteryDischargeCurrent;
  final String? statusBits;
  final double? pvChargingPower;
  final String? operatingMode;
  final String? warnings;
  final String? rawResponse;
  const InverterLogEntry(
      {required this.id,
      required this.recordedAt,
      this.gridVoltage,
      this.gridFrequency,
      this.acOutputVoltage,
      this.acOutputFrequency,
      this.outputApparentPower,
      this.outputActivePower,
      this.loadPercent,
      this.busVoltage,
      this.batteryVoltage,
      this.batteryChargeCurrent,
      this.batteryCapacity,
      this.heatsinkTemp,
      this.pvInputCurrent,
      this.pvInputVoltage,
      this.batteryVoltageScc,
      this.batteryDischargeCurrent,
      this.statusBits,
      this.pvChargingPower,
      this.operatingMode,
      this.warnings,
      this.rawResponse});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    if (!nullToAbsent || gridVoltage != null) {
      map['grid_voltage'] = Variable<double>(gridVoltage);
    }
    if (!nullToAbsent || gridFrequency != null) {
      map['grid_frequency'] = Variable<double>(gridFrequency);
    }
    if (!nullToAbsent || acOutputVoltage != null) {
      map['ac_output_voltage'] = Variable<double>(acOutputVoltage);
    }
    if (!nullToAbsent || acOutputFrequency != null) {
      map['ac_output_frequency'] = Variable<double>(acOutputFrequency);
    }
    if (!nullToAbsent || outputApparentPower != null) {
      map['output_apparent_power'] = Variable<double>(outputApparentPower);
    }
    if (!nullToAbsent || outputActivePower != null) {
      map['output_active_power'] = Variable<double>(outputActivePower);
    }
    if (!nullToAbsent || loadPercent != null) {
      map['load_percent'] = Variable<double>(loadPercent);
    }
    if (!nullToAbsent || busVoltage != null) {
      map['bus_voltage'] = Variable<double>(busVoltage);
    }
    if (!nullToAbsent || batteryVoltage != null) {
      map['battery_voltage'] = Variable<double>(batteryVoltage);
    }
    if (!nullToAbsent || batteryChargeCurrent != null) {
      map['battery_charge_current'] = Variable<double>(batteryChargeCurrent);
    }
    if (!nullToAbsent || batteryCapacity != null) {
      map['battery_capacity'] = Variable<double>(batteryCapacity);
    }
    if (!nullToAbsent || heatsinkTemp != null) {
      map['heatsink_temp'] = Variable<double>(heatsinkTemp);
    }
    if (!nullToAbsent || pvInputCurrent != null) {
      map['pv_input_current'] = Variable<double>(pvInputCurrent);
    }
    if (!nullToAbsent || pvInputVoltage != null) {
      map['pv_input_voltage'] = Variable<double>(pvInputVoltage);
    }
    if (!nullToAbsent || batteryVoltageScc != null) {
      map['battery_voltage_scc'] = Variable<double>(batteryVoltageScc);
    }
    if (!nullToAbsent || batteryDischargeCurrent != null) {
      map['battery_discharge_current'] =
          Variable<double>(batteryDischargeCurrent);
    }
    if (!nullToAbsent || statusBits != null) {
      map['status_bits'] = Variable<String>(statusBits);
    }
    if (!nullToAbsent || pvChargingPower != null) {
      map['pv_charging_power'] = Variable<double>(pvChargingPower);
    }
    if (!nullToAbsent || operatingMode != null) {
      map['operating_mode'] = Variable<String>(operatingMode);
    }
    if (!nullToAbsent || warnings != null) {
      map['warnings'] = Variable<String>(warnings);
    }
    if (!nullToAbsent || rawResponse != null) {
      map['raw_response'] = Variable<String>(rawResponse);
    }
    return map;
  }

  InverterLogEntriesCompanion toCompanion(bool nullToAbsent) {
    return InverterLogEntriesCompanion(
      id: Value(id),
      recordedAt: Value(recordedAt),
      gridVoltage: gridVoltage == null && nullToAbsent
          ? const Value.absent()
          : Value(gridVoltage),
      gridFrequency: gridFrequency == null && nullToAbsent
          ? const Value.absent()
          : Value(gridFrequency),
      acOutputVoltage: acOutputVoltage == null && nullToAbsent
          ? const Value.absent()
          : Value(acOutputVoltage),
      acOutputFrequency: acOutputFrequency == null && nullToAbsent
          ? const Value.absent()
          : Value(acOutputFrequency),
      outputApparentPower: outputApparentPower == null && nullToAbsent
          ? const Value.absent()
          : Value(outputApparentPower),
      outputActivePower: outputActivePower == null && nullToAbsent
          ? const Value.absent()
          : Value(outputActivePower),
      loadPercent: loadPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(loadPercent),
      busVoltage: busVoltage == null && nullToAbsent
          ? const Value.absent()
          : Value(busVoltage),
      batteryVoltage: batteryVoltage == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryVoltage),
      batteryChargeCurrent: batteryChargeCurrent == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryChargeCurrent),
      batteryCapacity: batteryCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryCapacity),
      heatsinkTemp: heatsinkTemp == null && nullToAbsent
          ? const Value.absent()
          : Value(heatsinkTemp),
      pvInputCurrent: pvInputCurrent == null && nullToAbsent
          ? const Value.absent()
          : Value(pvInputCurrent),
      pvInputVoltage: pvInputVoltage == null && nullToAbsent
          ? const Value.absent()
          : Value(pvInputVoltage),
      batteryVoltageScc: batteryVoltageScc == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryVoltageScc),
      batteryDischargeCurrent: batteryDischargeCurrent == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryDischargeCurrent),
      statusBits: statusBits == null && nullToAbsent
          ? const Value.absent()
          : Value(statusBits),
      pvChargingPower: pvChargingPower == null && nullToAbsent
          ? const Value.absent()
          : Value(pvChargingPower),
      operatingMode: operatingMode == null && nullToAbsent
          ? const Value.absent()
          : Value(operatingMode),
      warnings: warnings == null && nullToAbsent
          ? const Value.absent()
          : Value(warnings),
      rawResponse: rawResponse == null && nullToAbsent
          ? const Value.absent()
          : Value(rawResponse),
    );
  }

  factory InverterLogEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InverterLogEntry(
      id: serializer.fromJson<String>(json['id']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      gridVoltage: serializer.fromJson<double?>(json['gridVoltage']),
      gridFrequency: serializer.fromJson<double?>(json['gridFrequency']),
      acOutputVoltage: serializer.fromJson<double?>(json['acOutputVoltage']),
      acOutputFrequency:
          serializer.fromJson<double?>(json['acOutputFrequency']),
      outputApparentPower:
          serializer.fromJson<double?>(json['outputApparentPower']),
      outputActivePower:
          serializer.fromJson<double?>(json['outputActivePower']),
      loadPercent: serializer.fromJson<double?>(json['loadPercent']),
      busVoltage: serializer.fromJson<double?>(json['busVoltage']),
      batteryVoltage: serializer.fromJson<double?>(json['batteryVoltage']),
      batteryChargeCurrent:
          serializer.fromJson<double?>(json['batteryChargeCurrent']),
      batteryCapacity: serializer.fromJson<double?>(json['batteryCapacity']),
      heatsinkTemp: serializer.fromJson<double?>(json['heatsinkTemp']),
      pvInputCurrent: serializer.fromJson<double?>(json['pvInputCurrent']),
      pvInputVoltage: serializer.fromJson<double?>(json['pvInputVoltage']),
      batteryVoltageScc:
          serializer.fromJson<double?>(json['batteryVoltageScc']),
      batteryDischargeCurrent:
          serializer.fromJson<double?>(json['batteryDischargeCurrent']),
      statusBits: serializer.fromJson<String?>(json['statusBits']),
      pvChargingPower: serializer.fromJson<double?>(json['pvChargingPower']),
      operatingMode: serializer.fromJson<String?>(json['operatingMode']),
      warnings: serializer.fromJson<String?>(json['warnings']),
      rawResponse: serializer.fromJson<String?>(json['rawResponse']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'gridVoltage': serializer.toJson<double?>(gridVoltage),
      'gridFrequency': serializer.toJson<double?>(gridFrequency),
      'acOutputVoltage': serializer.toJson<double?>(acOutputVoltage),
      'acOutputFrequency': serializer.toJson<double?>(acOutputFrequency),
      'outputApparentPower': serializer.toJson<double?>(outputApparentPower),
      'outputActivePower': serializer.toJson<double?>(outputActivePower),
      'loadPercent': serializer.toJson<double?>(loadPercent),
      'busVoltage': serializer.toJson<double?>(busVoltage),
      'batteryVoltage': serializer.toJson<double?>(batteryVoltage),
      'batteryChargeCurrent': serializer.toJson<double?>(batteryChargeCurrent),
      'batteryCapacity': serializer.toJson<double?>(batteryCapacity),
      'heatsinkTemp': serializer.toJson<double?>(heatsinkTemp),
      'pvInputCurrent': serializer.toJson<double?>(pvInputCurrent),
      'pvInputVoltage': serializer.toJson<double?>(pvInputVoltage),
      'batteryVoltageScc': serializer.toJson<double?>(batteryVoltageScc),
      'batteryDischargeCurrent':
          serializer.toJson<double?>(batteryDischargeCurrent),
      'statusBits': serializer.toJson<String?>(statusBits),
      'pvChargingPower': serializer.toJson<double?>(pvChargingPower),
      'operatingMode': serializer.toJson<String?>(operatingMode),
      'warnings': serializer.toJson<String?>(warnings),
      'rawResponse': serializer.toJson<String?>(rawResponse),
    };
  }

  InverterLogEntry copyWith(
          {String? id,
          DateTime? recordedAt,
          Value<double?> gridVoltage = const Value.absent(),
          Value<double?> gridFrequency = const Value.absent(),
          Value<double?> acOutputVoltage = const Value.absent(),
          Value<double?> acOutputFrequency = const Value.absent(),
          Value<double?> outputApparentPower = const Value.absent(),
          Value<double?> outputActivePower = const Value.absent(),
          Value<double?> loadPercent = const Value.absent(),
          Value<double?> busVoltage = const Value.absent(),
          Value<double?> batteryVoltage = const Value.absent(),
          Value<double?> batteryChargeCurrent = const Value.absent(),
          Value<double?> batteryCapacity = const Value.absent(),
          Value<double?> heatsinkTemp = const Value.absent(),
          Value<double?> pvInputCurrent = const Value.absent(),
          Value<double?> pvInputVoltage = const Value.absent(),
          Value<double?> batteryVoltageScc = const Value.absent(),
          Value<double?> batteryDischargeCurrent = const Value.absent(),
          Value<String?> statusBits = const Value.absent(),
          Value<double?> pvChargingPower = const Value.absent(),
          Value<String?> operatingMode = const Value.absent(),
          Value<String?> warnings = const Value.absent(),
          Value<String?> rawResponse = const Value.absent()}) =>
      InverterLogEntry(
        id: id ?? this.id,
        recordedAt: recordedAt ?? this.recordedAt,
        gridVoltage: gridVoltage.present ? gridVoltage.value : this.gridVoltage,
        gridFrequency:
            gridFrequency.present ? gridFrequency.value : this.gridFrequency,
        acOutputVoltage: acOutputVoltage.present
            ? acOutputVoltage.value
            : this.acOutputVoltage,
        acOutputFrequency: acOutputFrequency.present
            ? acOutputFrequency.value
            : this.acOutputFrequency,
        outputApparentPower: outputApparentPower.present
            ? outputApparentPower.value
            : this.outputApparentPower,
        outputActivePower: outputActivePower.present
            ? outputActivePower.value
            : this.outputActivePower,
        loadPercent: loadPercent.present ? loadPercent.value : this.loadPercent,
        busVoltage: busVoltage.present ? busVoltage.value : this.busVoltage,
        batteryVoltage:
            batteryVoltage.present ? batteryVoltage.value : this.batteryVoltage,
        batteryChargeCurrent: batteryChargeCurrent.present
            ? batteryChargeCurrent.value
            : this.batteryChargeCurrent,
        batteryCapacity: batteryCapacity.present
            ? batteryCapacity.value
            : this.batteryCapacity,
        heatsinkTemp:
            heatsinkTemp.present ? heatsinkTemp.value : this.heatsinkTemp,
        pvInputCurrent:
            pvInputCurrent.present ? pvInputCurrent.value : this.pvInputCurrent,
        pvInputVoltage:
            pvInputVoltage.present ? pvInputVoltage.value : this.pvInputVoltage,
        batteryVoltageScc: batteryVoltageScc.present
            ? batteryVoltageScc.value
            : this.batteryVoltageScc,
        batteryDischargeCurrent: batteryDischargeCurrent.present
            ? batteryDischargeCurrent.value
            : this.batteryDischargeCurrent,
        statusBits: statusBits.present ? statusBits.value : this.statusBits,
        pvChargingPower: pvChargingPower.present
            ? pvChargingPower.value
            : this.pvChargingPower,
        operatingMode:
            operatingMode.present ? operatingMode.value : this.operatingMode,
        warnings: warnings.present ? warnings.value : this.warnings,
        rawResponse: rawResponse.present ? rawResponse.value : this.rawResponse,
      );
  InverterLogEntry copyWithCompanion(InverterLogEntriesCompanion data) {
    return InverterLogEntry(
      id: data.id.present ? data.id.value : this.id,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      gridVoltage:
          data.gridVoltage.present ? data.gridVoltage.value : this.gridVoltage,
      gridFrequency: data.gridFrequency.present
          ? data.gridFrequency.value
          : this.gridFrequency,
      acOutputVoltage: data.acOutputVoltage.present
          ? data.acOutputVoltage.value
          : this.acOutputVoltage,
      acOutputFrequency: data.acOutputFrequency.present
          ? data.acOutputFrequency.value
          : this.acOutputFrequency,
      outputApparentPower: data.outputApparentPower.present
          ? data.outputApparentPower.value
          : this.outputApparentPower,
      outputActivePower: data.outputActivePower.present
          ? data.outputActivePower.value
          : this.outputActivePower,
      loadPercent:
          data.loadPercent.present ? data.loadPercent.value : this.loadPercent,
      busVoltage:
          data.busVoltage.present ? data.busVoltage.value : this.busVoltage,
      batteryVoltage: data.batteryVoltage.present
          ? data.batteryVoltage.value
          : this.batteryVoltage,
      batteryChargeCurrent: data.batteryChargeCurrent.present
          ? data.batteryChargeCurrent.value
          : this.batteryChargeCurrent,
      batteryCapacity: data.batteryCapacity.present
          ? data.batteryCapacity.value
          : this.batteryCapacity,
      heatsinkTemp: data.heatsinkTemp.present
          ? data.heatsinkTemp.value
          : this.heatsinkTemp,
      pvInputCurrent: data.pvInputCurrent.present
          ? data.pvInputCurrent.value
          : this.pvInputCurrent,
      pvInputVoltage: data.pvInputVoltage.present
          ? data.pvInputVoltage.value
          : this.pvInputVoltage,
      batteryVoltageScc: data.batteryVoltageScc.present
          ? data.batteryVoltageScc.value
          : this.batteryVoltageScc,
      batteryDischargeCurrent: data.batteryDischargeCurrent.present
          ? data.batteryDischargeCurrent.value
          : this.batteryDischargeCurrent,
      statusBits:
          data.statusBits.present ? data.statusBits.value : this.statusBits,
      pvChargingPower: data.pvChargingPower.present
          ? data.pvChargingPower.value
          : this.pvChargingPower,
      operatingMode: data.operatingMode.present
          ? data.operatingMode.value
          : this.operatingMode,
      warnings: data.warnings.present ? data.warnings.value : this.warnings,
      rawResponse:
          data.rawResponse.present ? data.rawResponse.value : this.rawResponse,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InverterLogEntry(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('gridVoltage: $gridVoltage, ')
          ..write('gridFrequency: $gridFrequency, ')
          ..write('acOutputVoltage: $acOutputVoltage, ')
          ..write('acOutputFrequency: $acOutputFrequency, ')
          ..write('outputApparentPower: $outputApparentPower, ')
          ..write('outputActivePower: $outputActivePower, ')
          ..write('loadPercent: $loadPercent, ')
          ..write('busVoltage: $busVoltage, ')
          ..write('batteryVoltage: $batteryVoltage, ')
          ..write('batteryChargeCurrent: $batteryChargeCurrent, ')
          ..write('batteryCapacity: $batteryCapacity, ')
          ..write('heatsinkTemp: $heatsinkTemp, ')
          ..write('pvInputCurrent: $pvInputCurrent, ')
          ..write('pvInputVoltage: $pvInputVoltage, ')
          ..write('batteryVoltageScc: $batteryVoltageScc, ')
          ..write('batteryDischargeCurrent: $batteryDischargeCurrent, ')
          ..write('statusBits: $statusBits, ')
          ..write('pvChargingPower: $pvChargingPower, ')
          ..write('operatingMode: $operatingMode, ')
          ..write('warnings: $warnings, ')
          ..write('rawResponse: $rawResponse')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        recordedAt,
        gridVoltage,
        gridFrequency,
        acOutputVoltage,
        acOutputFrequency,
        outputApparentPower,
        outputActivePower,
        loadPercent,
        busVoltage,
        batteryVoltage,
        batteryChargeCurrent,
        batteryCapacity,
        heatsinkTemp,
        pvInputCurrent,
        pvInputVoltage,
        batteryVoltageScc,
        batteryDischargeCurrent,
        statusBits,
        pvChargingPower,
        operatingMode,
        warnings,
        rawResponse
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InverterLogEntry &&
          other.id == this.id &&
          other.recordedAt == this.recordedAt &&
          other.gridVoltage == this.gridVoltage &&
          other.gridFrequency == this.gridFrequency &&
          other.acOutputVoltage == this.acOutputVoltage &&
          other.acOutputFrequency == this.acOutputFrequency &&
          other.outputApparentPower == this.outputApparentPower &&
          other.outputActivePower == this.outputActivePower &&
          other.loadPercent == this.loadPercent &&
          other.busVoltage == this.busVoltage &&
          other.batteryVoltage == this.batteryVoltage &&
          other.batteryChargeCurrent == this.batteryChargeCurrent &&
          other.batteryCapacity == this.batteryCapacity &&
          other.heatsinkTemp == this.heatsinkTemp &&
          other.pvInputCurrent == this.pvInputCurrent &&
          other.pvInputVoltage == this.pvInputVoltage &&
          other.batteryVoltageScc == this.batteryVoltageScc &&
          other.batteryDischargeCurrent == this.batteryDischargeCurrent &&
          other.statusBits == this.statusBits &&
          other.pvChargingPower == this.pvChargingPower &&
          other.operatingMode == this.operatingMode &&
          other.warnings == this.warnings &&
          other.rawResponse == this.rawResponse);
}

class InverterLogEntriesCompanion extends UpdateCompanion<InverterLogEntry> {
  final Value<String> id;
  final Value<DateTime> recordedAt;
  final Value<double?> gridVoltage;
  final Value<double?> gridFrequency;
  final Value<double?> acOutputVoltage;
  final Value<double?> acOutputFrequency;
  final Value<double?> outputApparentPower;
  final Value<double?> outputActivePower;
  final Value<double?> loadPercent;
  final Value<double?> busVoltage;
  final Value<double?> batteryVoltage;
  final Value<double?> batteryChargeCurrent;
  final Value<double?> batteryCapacity;
  final Value<double?> heatsinkTemp;
  final Value<double?> pvInputCurrent;
  final Value<double?> pvInputVoltage;
  final Value<double?> batteryVoltageScc;
  final Value<double?> batteryDischargeCurrent;
  final Value<String?> statusBits;
  final Value<double?> pvChargingPower;
  final Value<String?> operatingMode;
  final Value<String?> warnings;
  final Value<String?> rawResponse;
  final Value<int> rowid;
  const InverterLogEntriesCompanion({
    this.id = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.gridVoltage = const Value.absent(),
    this.gridFrequency = const Value.absent(),
    this.acOutputVoltage = const Value.absent(),
    this.acOutputFrequency = const Value.absent(),
    this.outputApparentPower = const Value.absent(),
    this.outputActivePower = const Value.absent(),
    this.loadPercent = const Value.absent(),
    this.busVoltage = const Value.absent(),
    this.batteryVoltage = const Value.absent(),
    this.batteryChargeCurrent = const Value.absent(),
    this.batteryCapacity = const Value.absent(),
    this.heatsinkTemp = const Value.absent(),
    this.pvInputCurrent = const Value.absent(),
    this.pvInputVoltage = const Value.absent(),
    this.batteryVoltageScc = const Value.absent(),
    this.batteryDischargeCurrent = const Value.absent(),
    this.statusBits = const Value.absent(),
    this.pvChargingPower = const Value.absent(),
    this.operatingMode = const Value.absent(),
    this.warnings = const Value.absent(),
    this.rawResponse = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InverterLogEntriesCompanion.insert({
    required String id,
    required DateTime recordedAt,
    this.gridVoltage = const Value.absent(),
    this.gridFrequency = const Value.absent(),
    this.acOutputVoltage = const Value.absent(),
    this.acOutputFrequency = const Value.absent(),
    this.outputApparentPower = const Value.absent(),
    this.outputActivePower = const Value.absent(),
    this.loadPercent = const Value.absent(),
    this.busVoltage = const Value.absent(),
    this.batteryVoltage = const Value.absent(),
    this.batteryChargeCurrent = const Value.absent(),
    this.batteryCapacity = const Value.absent(),
    this.heatsinkTemp = const Value.absent(),
    this.pvInputCurrent = const Value.absent(),
    this.pvInputVoltage = const Value.absent(),
    this.batteryVoltageScc = const Value.absent(),
    this.batteryDischargeCurrent = const Value.absent(),
    this.statusBits = const Value.absent(),
    this.pvChargingPower = const Value.absent(),
    this.operatingMode = const Value.absent(),
    this.warnings = const Value.absent(),
    this.rawResponse = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordedAt = Value(recordedAt);
  static Insertable<InverterLogEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? recordedAt,
    Expression<double>? gridVoltage,
    Expression<double>? gridFrequency,
    Expression<double>? acOutputVoltage,
    Expression<double>? acOutputFrequency,
    Expression<double>? outputApparentPower,
    Expression<double>? outputActivePower,
    Expression<double>? loadPercent,
    Expression<double>? busVoltage,
    Expression<double>? batteryVoltage,
    Expression<double>? batteryChargeCurrent,
    Expression<double>? batteryCapacity,
    Expression<double>? heatsinkTemp,
    Expression<double>? pvInputCurrent,
    Expression<double>? pvInputVoltage,
    Expression<double>? batteryVoltageScc,
    Expression<double>? batteryDischargeCurrent,
    Expression<String>? statusBits,
    Expression<double>? pvChargingPower,
    Expression<String>? operatingMode,
    Expression<String>? warnings,
    Expression<String>? rawResponse,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (gridVoltage != null) 'grid_voltage': gridVoltage,
      if (gridFrequency != null) 'grid_frequency': gridFrequency,
      if (acOutputVoltage != null) 'ac_output_voltage': acOutputVoltage,
      if (acOutputFrequency != null) 'ac_output_frequency': acOutputFrequency,
      if (outputApparentPower != null)
        'output_apparent_power': outputApparentPower,
      if (outputActivePower != null) 'output_active_power': outputActivePower,
      if (loadPercent != null) 'load_percent': loadPercent,
      if (busVoltage != null) 'bus_voltage': busVoltage,
      if (batteryVoltage != null) 'battery_voltage': batteryVoltage,
      if (batteryChargeCurrent != null)
        'battery_charge_current': batteryChargeCurrent,
      if (batteryCapacity != null) 'battery_capacity': batteryCapacity,
      if (heatsinkTemp != null) 'heatsink_temp': heatsinkTemp,
      if (pvInputCurrent != null) 'pv_input_current': pvInputCurrent,
      if (pvInputVoltage != null) 'pv_input_voltage': pvInputVoltage,
      if (batteryVoltageScc != null) 'battery_voltage_scc': batteryVoltageScc,
      if (batteryDischargeCurrent != null)
        'battery_discharge_current': batteryDischargeCurrent,
      if (statusBits != null) 'status_bits': statusBits,
      if (pvChargingPower != null) 'pv_charging_power': pvChargingPower,
      if (operatingMode != null) 'operating_mode': operatingMode,
      if (warnings != null) 'warnings': warnings,
      if (rawResponse != null) 'raw_response': rawResponse,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InverterLogEntriesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? recordedAt,
      Value<double?>? gridVoltage,
      Value<double?>? gridFrequency,
      Value<double?>? acOutputVoltage,
      Value<double?>? acOutputFrequency,
      Value<double?>? outputApparentPower,
      Value<double?>? outputActivePower,
      Value<double?>? loadPercent,
      Value<double?>? busVoltage,
      Value<double?>? batteryVoltage,
      Value<double?>? batteryChargeCurrent,
      Value<double?>? batteryCapacity,
      Value<double?>? heatsinkTemp,
      Value<double?>? pvInputCurrent,
      Value<double?>? pvInputVoltage,
      Value<double?>? batteryVoltageScc,
      Value<double?>? batteryDischargeCurrent,
      Value<String?>? statusBits,
      Value<double?>? pvChargingPower,
      Value<String?>? operatingMode,
      Value<String?>? warnings,
      Value<String?>? rawResponse,
      Value<int>? rowid}) {
    return InverterLogEntriesCompanion(
      id: id ?? this.id,
      recordedAt: recordedAt ?? this.recordedAt,
      gridVoltage: gridVoltage ?? this.gridVoltage,
      gridFrequency: gridFrequency ?? this.gridFrequency,
      acOutputVoltage: acOutputVoltage ?? this.acOutputVoltage,
      acOutputFrequency: acOutputFrequency ?? this.acOutputFrequency,
      outputApparentPower: outputApparentPower ?? this.outputApparentPower,
      outputActivePower: outputActivePower ?? this.outputActivePower,
      loadPercent: loadPercent ?? this.loadPercent,
      busVoltage: busVoltage ?? this.busVoltage,
      batteryVoltage: batteryVoltage ?? this.batteryVoltage,
      batteryChargeCurrent: batteryChargeCurrent ?? this.batteryChargeCurrent,
      batteryCapacity: batteryCapacity ?? this.batteryCapacity,
      heatsinkTemp: heatsinkTemp ?? this.heatsinkTemp,
      pvInputCurrent: pvInputCurrent ?? this.pvInputCurrent,
      pvInputVoltage: pvInputVoltage ?? this.pvInputVoltage,
      batteryVoltageScc: batteryVoltageScc ?? this.batteryVoltageScc,
      batteryDischargeCurrent:
          batteryDischargeCurrent ?? this.batteryDischargeCurrent,
      statusBits: statusBits ?? this.statusBits,
      pvChargingPower: pvChargingPower ?? this.pvChargingPower,
      operatingMode: operatingMode ?? this.operatingMode,
      warnings: warnings ?? this.warnings,
      rawResponse: rawResponse ?? this.rawResponse,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (gridVoltage.present) {
      map['grid_voltage'] = Variable<double>(gridVoltage.value);
    }
    if (gridFrequency.present) {
      map['grid_frequency'] = Variable<double>(gridFrequency.value);
    }
    if (acOutputVoltage.present) {
      map['ac_output_voltage'] = Variable<double>(acOutputVoltage.value);
    }
    if (acOutputFrequency.present) {
      map['ac_output_frequency'] = Variable<double>(acOutputFrequency.value);
    }
    if (outputApparentPower.present) {
      map['output_apparent_power'] =
          Variable<double>(outputApparentPower.value);
    }
    if (outputActivePower.present) {
      map['output_active_power'] = Variable<double>(outputActivePower.value);
    }
    if (loadPercent.present) {
      map['load_percent'] = Variable<double>(loadPercent.value);
    }
    if (busVoltage.present) {
      map['bus_voltage'] = Variable<double>(busVoltage.value);
    }
    if (batteryVoltage.present) {
      map['battery_voltage'] = Variable<double>(batteryVoltage.value);
    }
    if (batteryChargeCurrent.present) {
      map['battery_charge_current'] =
          Variable<double>(batteryChargeCurrent.value);
    }
    if (batteryCapacity.present) {
      map['battery_capacity'] = Variable<double>(batteryCapacity.value);
    }
    if (heatsinkTemp.present) {
      map['heatsink_temp'] = Variable<double>(heatsinkTemp.value);
    }
    if (pvInputCurrent.present) {
      map['pv_input_current'] = Variable<double>(pvInputCurrent.value);
    }
    if (pvInputVoltage.present) {
      map['pv_input_voltage'] = Variable<double>(pvInputVoltage.value);
    }
    if (batteryVoltageScc.present) {
      map['battery_voltage_scc'] = Variable<double>(batteryVoltageScc.value);
    }
    if (batteryDischargeCurrent.present) {
      map['battery_discharge_current'] =
          Variable<double>(batteryDischargeCurrent.value);
    }
    if (statusBits.present) {
      map['status_bits'] = Variable<String>(statusBits.value);
    }
    if (pvChargingPower.present) {
      map['pv_charging_power'] = Variable<double>(pvChargingPower.value);
    }
    if (operatingMode.present) {
      map['operating_mode'] = Variable<String>(operatingMode.value);
    }
    if (warnings.present) {
      map['warnings'] = Variable<String>(warnings.value);
    }
    if (rawResponse.present) {
      map['raw_response'] = Variable<String>(rawResponse.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InverterLogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('gridVoltage: $gridVoltage, ')
          ..write('gridFrequency: $gridFrequency, ')
          ..write('acOutputVoltage: $acOutputVoltage, ')
          ..write('acOutputFrequency: $acOutputFrequency, ')
          ..write('outputApparentPower: $outputApparentPower, ')
          ..write('outputActivePower: $outputActivePower, ')
          ..write('loadPercent: $loadPercent, ')
          ..write('busVoltage: $busVoltage, ')
          ..write('batteryVoltage: $batteryVoltage, ')
          ..write('batteryChargeCurrent: $batteryChargeCurrent, ')
          ..write('batteryCapacity: $batteryCapacity, ')
          ..write('heatsinkTemp: $heatsinkTemp, ')
          ..write('pvInputCurrent: $pvInputCurrent, ')
          ..write('pvInputVoltage: $pvInputVoltage, ')
          ..write('batteryVoltageScc: $batteryVoltageScc, ')
          ..write('batteryDischargeCurrent: $batteryDischargeCurrent, ')
          ..write('statusBits: $statusBits, ')
          ..write('pvChargingPower: $pvChargingPower, ')
          ..write('operatingMode: $operatingMode, ')
          ..write('warnings: $warnings, ')
          ..write('rawResponse: $rawResponse, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ApplianceEntriesTable applianceEntries =
      $ApplianceEntriesTable(this);
  late final $BillEntriesTable billEntries = $BillEntriesTable(this);
  late final $OutageEntriesTable outageEntries = $OutageEntriesTable(this);
  late final $ReminderEntriesTable reminderEntries =
      $ReminderEntriesTable(this);
  late final $InverterLogEntriesTable inverterLogEntries =
      $InverterLogEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        applianceEntries,
        billEntries,
        outageEntries,
        reminderEntries,
        inverterLogEntries
      ];
}

typedef $$ApplianceEntriesTableCreateCompanionBuilder
    = ApplianceEntriesCompanion Function({
  required String id,
  required String name,
  required double watts,
  required double hoursPerDay,
  required bool isOn,
  Value<int> rowid,
});
typedef $$ApplianceEntriesTableUpdateCompanionBuilder
    = ApplianceEntriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<double> watts,
  Value<double> hoursPerDay,
  Value<bool> isOn,
  Value<int> rowid,
});

class $$ApplianceEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ApplianceEntriesTable> {
  $$ApplianceEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get watts => $composableBuilder(
      column: $table.watts, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get hoursPerDay => $composableBuilder(
      column: $table.hoursPerDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isOn => $composableBuilder(
      column: $table.isOn, builder: (column) => ColumnFilters(column));
}

class $$ApplianceEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ApplianceEntriesTable> {
  $$ApplianceEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get watts => $composableBuilder(
      column: $table.watts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get hoursPerDay => $composableBuilder(
      column: $table.hoursPerDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isOn => $composableBuilder(
      column: $table.isOn, builder: (column) => ColumnOrderings(column));
}

class $$ApplianceEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApplianceEntriesTable> {
  $$ApplianceEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get watts =>
      $composableBuilder(column: $table.watts, builder: (column) => column);

  GeneratedColumn<double> get hoursPerDay => $composableBuilder(
      column: $table.hoursPerDay, builder: (column) => column);

  GeneratedColumn<bool> get isOn =>
      $composableBuilder(column: $table.isOn, builder: (column) => column);
}

class $$ApplianceEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ApplianceEntriesTable,
    ApplianceEntry,
    $$ApplianceEntriesTableFilterComposer,
    $$ApplianceEntriesTableOrderingComposer,
    $$ApplianceEntriesTableAnnotationComposer,
    $$ApplianceEntriesTableCreateCompanionBuilder,
    $$ApplianceEntriesTableUpdateCompanionBuilder,
    (
      ApplianceEntry,
      BaseReferences<_$AppDatabase, $ApplianceEntriesTable, ApplianceEntry>
    ),
    ApplianceEntry,
    PrefetchHooks Function()> {
  $$ApplianceEntriesTableTableManager(
      _$AppDatabase db, $ApplianceEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApplianceEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApplianceEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApplianceEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> watts = const Value.absent(),
            Value<double> hoursPerDay = const Value.absent(),
            Value<bool> isOn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ApplianceEntriesCompanion(
            id: id,
            name: name,
            watts: watts,
            hoursPerDay: hoursPerDay,
            isOn: isOn,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required double watts,
            required double hoursPerDay,
            required bool isOn,
            Value<int> rowid = const Value.absent(),
          }) =>
              ApplianceEntriesCompanion.insert(
            id: id,
            name: name,
            watts: watts,
            hoursPerDay: hoursPerDay,
            isOn: isOn,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ApplianceEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ApplianceEntriesTable,
    ApplianceEntry,
    $$ApplianceEntriesTableFilterComposer,
    $$ApplianceEntriesTableOrderingComposer,
    $$ApplianceEntriesTableAnnotationComposer,
    $$ApplianceEntriesTableCreateCompanionBuilder,
    $$ApplianceEntriesTableUpdateCompanionBuilder,
    (
      ApplianceEntry,
      BaseReferences<_$AppDatabase, $ApplianceEntriesTable, ApplianceEntry>
    ),
    ApplianceEntry,
    PrefetchHooks Function()>;
typedef $$BillEntriesTableCreateCompanionBuilder = BillEntriesCompanion
    Function({
  required String id,
  required double units,
  required double ratePerUnit,
  required double totalAmount,
  required DateTime date,
  Value<int> rowid,
});
typedef $$BillEntriesTableUpdateCompanionBuilder = BillEntriesCompanion
    Function({
  Value<String> id,
  Value<double> units,
  Value<double> ratePerUnit,
  Value<double> totalAmount,
  Value<DateTime> date,
  Value<int> rowid,
});

class $$BillEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $BillEntriesTable> {
  $$BillEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ratePerUnit => $composableBuilder(
      column: $table.ratePerUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));
}

class $$BillEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $BillEntriesTable> {
  $$BillEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ratePerUnit => $composableBuilder(
      column: $table.ratePerUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));
}

class $$BillEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BillEntriesTable> {
  $$BillEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get units =>
      $composableBuilder(column: $table.units, builder: (column) => column);

  GeneratedColumn<double> get ratePerUnit => $composableBuilder(
      column: $table.ratePerUnit, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$BillEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BillEntriesTable,
    BillEntry,
    $$BillEntriesTableFilterComposer,
    $$BillEntriesTableOrderingComposer,
    $$BillEntriesTableAnnotationComposer,
    $$BillEntriesTableCreateCompanionBuilder,
    $$BillEntriesTableUpdateCompanionBuilder,
    (BillEntry, BaseReferences<_$AppDatabase, $BillEntriesTable, BillEntry>),
    BillEntry,
    PrefetchHooks Function()> {
  $$BillEntriesTableTableManager(_$AppDatabase db, $BillEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BillEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BillEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BillEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<double> units = const Value.absent(),
            Value<double> ratePerUnit = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BillEntriesCompanion(
            id: id,
            units: units,
            ratePerUnit: ratePerUnit,
            totalAmount: totalAmount,
            date: date,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required double units,
            required double ratePerUnit,
            required double totalAmount,
            required DateTime date,
            Value<int> rowid = const Value.absent(),
          }) =>
              BillEntriesCompanion.insert(
            id: id,
            units: units,
            ratePerUnit: ratePerUnit,
            totalAmount: totalAmount,
            date: date,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BillEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BillEntriesTable,
    BillEntry,
    $$BillEntriesTableFilterComposer,
    $$BillEntriesTableOrderingComposer,
    $$BillEntriesTableAnnotationComposer,
    $$BillEntriesTableCreateCompanionBuilder,
    $$BillEntriesTableUpdateCompanionBuilder,
    (BillEntry, BaseReferences<_$AppDatabase, $BillEntriesTable, BillEntry>),
    BillEntry,
    PrefetchHooks Function()>;
typedef $$OutageEntriesTableCreateCompanionBuilder = OutageEntriesCompanion
    Function({
  required String id,
  required DateTime startTime,
  required DateTime endTime,
  Value<int> rowid,
});
typedef $$OutageEntriesTableUpdateCompanionBuilder = OutageEntriesCompanion
    Function({
  Value<String> id,
  Value<DateTime> startTime,
  Value<DateTime> endTime,
  Value<int> rowid,
});

class $$OutageEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $OutageEntriesTable> {
  $$OutageEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));
}

class $$OutageEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $OutageEntriesTable> {
  $$OutageEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));
}

class $$OutageEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutageEntriesTable> {
  $$OutageEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);
}

class $$OutageEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OutageEntriesTable,
    OutageEntry,
    $$OutageEntriesTableFilterComposer,
    $$OutageEntriesTableOrderingComposer,
    $$OutageEntriesTableAnnotationComposer,
    $$OutageEntriesTableCreateCompanionBuilder,
    $$OutageEntriesTableUpdateCompanionBuilder,
    (
      OutageEntry,
      BaseReferences<_$AppDatabase, $OutageEntriesTable, OutageEntry>
    ),
    OutageEntry,
    PrefetchHooks Function()> {
  $$OutageEntriesTableTableManager(_$AppDatabase db, $OutageEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutageEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutageEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutageEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> startTime = const Value.absent(),
            Value<DateTime> endTime = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OutageEntriesCompanion(
            id: id,
            startTime: startTime,
            endTime: endTime,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime startTime,
            required DateTime endTime,
            Value<int> rowid = const Value.absent(),
          }) =>
              OutageEntriesCompanion.insert(
            id: id,
            startTime: startTime,
            endTime: endTime,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OutageEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OutageEntriesTable,
    OutageEntry,
    $$OutageEntriesTableFilterComposer,
    $$OutageEntriesTableOrderingComposer,
    $$OutageEntriesTableAnnotationComposer,
    $$OutageEntriesTableCreateCompanionBuilder,
    $$OutageEntriesTableUpdateCompanionBuilder,
    (
      OutageEntry,
      BaseReferences<_$AppDatabase, $OutageEntriesTable, OutageEntry>
    ),
    OutageEntry,
    PrefetchHooks Function()>;
typedef $$ReminderEntriesTableCreateCompanionBuilder = ReminderEntriesCompanion
    Function({
  required String id,
  required String title,
  required String description,
  required DateTime date,
  Value<int> rowid,
});
typedef $$ReminderEntriesTableUpdateCompanionBuilder = ReminderEntriesCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> description,
  Value<DateTime> date,
  Value<int> rowid,
});

class $$ReminderEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderEntriesTable> {
  $$ReminderEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));
}

class $$ReminderEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderEntriesTable> {
  $$ReminderEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));
}

class $$ReminderEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderEntriesTable> {
  $$ReminderEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$ReminderEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReminderEntriesTable,
    ReminderEntry,
    $$ReminderEntriesTableFilterComposer,
    $$ReminderEntriesTableOrderingComposer,
    $$ReminderEntriesTableAnnotationComposer,
    $$ReminderEntriesTableCreateCompanionBuilder,
    $$ReminderEntriesTableUpdateCompanionBuilder,
    (
      ReminderEntry,
      BaseReferences<_$AppDatabase, $ReminderEntriesTable, ReminderEntry>
    ),
    ReminderEntry,
    PrefetchHooks Function()> {
  $$ReminderEntriesTableTableManager(
      _$AppDatabase db, $ReminderEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ReminderEntriesCompanion(
            id: id,
            title: title,
            description: description,
            date: date,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String description,
            required DateTime date,
            Value<int> rowid = const Value.absent(),
          }) =>
              ReminderEntriesCompanion.insert(
            id: id,
            title: title,
            description: description,
            date: date,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ReminderEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReminderEntriesTable,
    ReminderEntry,
    $$ReminderEntriesTableFilterComposer,
    $$ReminderEntriesTableOrderingComposer,
    $$ReminderEntriesTableAnnotationComposer,
    $$ReminderEntriesTableCreateCompanionBuilder,
    $$ReminderEntriesTableUpdateCompanionBuilder,
    (
      ReminderEntry,
      BaseReferences<_$AppDatabase, $ReminderEntriesTable, ReminderEntry>
    ),
    ReminderEntry,
    PrefetchHooks Function()>;
typedef $$InverterLogEntriesTableCreateCompanionBuilder
    = InverterLogEntriesCompanion Function({
  required String id,
  required DateTime recordedAt,
  Value<double?> gridVoltage,
  Value<double?> gridFrequency,
  Value<double?> acOutputVoltage,
  Value<double?> acOutputFrequency,
  Value<double?> outputApparentPower,
  Value<double?> outputActivePower,
  Value<double?> loadPercent,
  Value<double?> busVoltage,
  Value<double?> batteryVoltage,
  Value<double?> batteryChargeCurrent,
  Value<double?> batteryCapacity,
  Value<double?> heatsinkTemp,
  Value<double?> pvInputCurrent,
  Value<double?> pvInputVoltage,
  Value<double?> batteryVoltageScc,
  Value<double?> batteryDischargeCurrent,
  Value<String?> statusBits,
  Value<double?> pvChargingPower,
  Value<String?> operatingMode,
  Value<String?> warnings,
  Value<String?> rawResponse,
  Value<int> rowid,
});
typedef $$InverterLogEntriesTableUpdateCompanionBuilder
    = InverterLogEntriesCompanion Function({
  Value<String> id,
  Value<DateTime> recordedAt,
  Value<double?> gridVoltage,
  Value<double?> gridFrequency,
  Value<double?> acOutputVoltage,
  Value<double?> acOutputFrequency,
  Value<double?> outputApparentPower,
  Value<double?> outputActivePower,
  Value<double?> loadPercent,
  Value<double?> busVoltage,
  Value<double?> batteryVoltage,
  Value<double?> batteryChargeCurrent,
  Value<double?> batteryCapacity,
  Value<double?> heatsinkTemp,
  Value<double?> pvInputCurrent,
  Value<double?> pvInputVoltage,
  Value<double?> batteryVoltageScc,
  Value<double?> batteryDischargeCurrent,
  Value<String?> statusBits,
  Value<double?> pvChargingPower,
  Value<String?> operatingMode,
  Value<String?> warnings,
  Value<String?> rawResponse,
  Value<int> rowid,
});

class $$InverterLogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $InverterLogEntriesTable> {
  $$InverterLogEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get gridVoltage => $composableBuilder(
      column: $table.gridVoltage, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get gridFrequency => $composableBuilder(
      column: $table.gridFrequency, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get acOutputVoltage => $composableBuilder(
      column: $table.acOutputVoltage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get acOutputFrequency => $composableBuilder(
      column: $table.acOutputFrequency,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get outputApparentPower => $composableBuilder(
      column: $table.outputApparentPower,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get outputActivePower => $composableBuilder(
      column: $table.outputActivePower,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get loadPercent => $composableBuilder(
      column: $table.loadPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get busVoltage => $composableBuilder(
      column: $table.busVoltage, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get batteryVoltage => $composableBuilder(
      column: $table.batteryVoltage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get batteryChargeCurrent => $composableBuilder(
      column: $table.batteryChargeCurrent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get batteryCapacity => $composableBuilder(
      column: $table.batteryCapacity,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get heatsinkTemp => $composableBuilder(
      column: $table.heatsinkTemp, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pvInputCurrent => $composableBuilder(
      column: $table.pvInputCurrent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pvInputVoltage => $composableBuilder(
      column: $table.pvInputVoltage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get batteryVoltageScc => $composableBuilder(
      column: $table.batteryVoltageScc,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get batteryDischargeCurrent => $composableBuilder(
      column: $table.batteryDischargeCurrent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statusBits => $composableBuilder(
      column: $table.statusBits, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pvChargingPower => $composableBuilder(
      column: $table.pvChargingPower,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operatingMode => $composableBuilder(
      column: $table.operatingMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get warnings => $composableBuilder(
      column: $table.warnings, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawResponse => $composableBuilder(
      column: $table.rawResponse, builder: (column) => ColumnFilters(column));
}

class $$InverterLogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $InverterLogEntriesTable> {
  $$InverterLogEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get gridVoltage => $composableBuilder(
      column: $table.gridVoltage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get gridFrequency => $composableBuilder(
      column: $table.gridFrequency,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get acOutputVoltage => $composableBuilder(
      column: $table.acOutputVoltage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get acOutputFrequency => $composableBuilder(
      column: $table.acOutputFrequency,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get outputApparentPower => $composableBuilder(
      column: $table.outputApparentPower,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get outputActivePower => $composableBuilder(
      column: $table.outputActivePower,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get loadPercent => $composableBuilder(
      column: $table.loadPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get busVoltage => $composableBuilder(
      column: $table.busVoltage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get batteryVoltage => $composableBuilder(
      column: $table.batteryVoltage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get batteryChargeCurrent => $composableBuilder(
      column: $table.batteryChargeCurrent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get batteryCapacity => $composableBuilder(
      column: $table.batteryCapacity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get heatsinkTemp => $composableBuilder(
      column: $table.heatsinkTemp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pvInputCurrent => $composableBuilder(
      column: $table.pvInputCurrent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pvInputVoltage => $composableBuilder(
      column: $table.pvInputVoltage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get batteryVoltageScc => $composableBuilder(
      column: $table.batteryVoltageScc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get batteryDischargeCurrent => $composableBuilder(
      column: $table.batteryDischargeCurrent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statusBits => $composableBuilder(
      column: $table.statusBits, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pvChargingPower => $composableBuilder(
      column: $table.pvChargingPower,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operatingMode => $composableBuilder(
      column: $table.operatingMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get warnings => $composableBuilder(
      column: $table.warnings, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawResponse => $composableBuilder(
      column: $table.rawResponse, builder: (column) => ColumnOrderings(column));
}

class $$InverterLogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InverterLogEntriesTable> {
  $$InverterLogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<double> get gridVoltage => $composableBuilder(
      column: $table.gridVoltage, builder: (column) => column);

  GeneratedColumn<double> get gridFrequency => $composableBuilder(
      column: $table.gridFrequency, builder: (column) => column);

  GeneratedColumn<double> get acOutputVoltage => $composableBuilder(
      column: $table.acOutputVoltage, builder: (column) => column);

  GeneratedColumn<double> get acOutputFrequency => $composableBuilder(
      column: $table.acOutputFrequency, builder: (column) => column);

  GeneratedColumn<double> get outputApparentPower => $composableBuilder(
      column: $table.outputApparentPower, builder: (column) => column);

  GeneratedColumn<double> get outputActivePower => $composableBuilder(
      column: $table.outputActivePower, builder: (column) => column);

  GeneratedColumn<double> get loadPercent => $composableBuilder(
      column: $table.loadPercent, builder: (column) => column);

  GeneratedColumn<double> get busVoltage => $composableBuilder(
      column: $table.busVoltage, builder: (column) => column);

  GeneratedColumn<double> get batteryVoltage => $composableBuilder(
      column: $table.batteryVoltage, builder: (column) => column);

  GeneratedColumn<double> get batteryChargeCurrent => $composableBuilder(
      column: $table.batteryChargeCurrent, builder: (column) => column);

  GeneratedColumn<double> get batteryCapacity => $composableBuilder(
      column: $table.batteryCapacity, builder: (column) => column);

  GeneratedColumn<double> get heatsinkTemp => $composableBuilder(
      column: $table.heatsinkTemp, builder: (column) => column);

  GeneratedColumn<double> get pvInputCurrent => $composableBuilder(
      column: $table.pvInputCurrent, builder: (column) => column);

  GeneratedColumn<double> get pvInputVoltage => $composableBuilder(
      column: $table.pvInputVoltage, builder: (column) => column);

  GeneratedColumn<double> get batteryVoltageScc => $composableBuilder(
      column: $table.batteryVoltageScc, builder: (column) => column);

  GeneratedColumn<double> get batteryDischargeCurrent => $composableBuilder(
      column: $table.batteryDischargeCurrent, builder: (column) => column);

  GeneratedColumn<String> get statusBits => $composableBuilder(
      column: $table.statusBits, builder: (column) => column);

  GeneratedColumn<double> get pvChargingPower => $composableBuilder(
      column: $table.pvChargingPower, builder: (column) => column);

  GeneratedColumn<String> get operatingMode => $composableBuilder(
      column: $table.operatingMode, builder: (column) => column);

  GeneratedColumn<String> get warnings =>
      $composableBuilder(column: $table.warnings, builder: (column) => column);

  GeneratedColumn<String> get rawResponse => $composableBuilder(
      column: $table.rawResponse, builder: (column) => column);
}

class $$InverterLogEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InverterLogEntriesTable,
    InverterLogEntry,
    $$InverterLogEntriesTableFilterComposer,
    $$InverterLogEntriesTableOrderingComposer,
    $$InverterLogEntriesTableAnnotationComposer,
    $$InverterLogEntriesTableCreateCompanionBuilder,
    $$InverterLogEntriesTableUpdateCompanionBuilder,
    (
      InverterLogEntry,
      BaseReferences<_$AppDatabase, $InverterLogEntriesTable, InverterLogEntry>
    ),
    InverterLogEntry,
    PrefetchHooks Function()> {
  $$InverterLogEntriesTableTableManager(
      _$AppDatabase db, $InverterLogEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InverterLogEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InverterLogEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InverterLogEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
            Value<double?> gridVoltage = const Value.absent(),
            Value<double?> gridFrequency = const Value.absent(),
            Value<double?> acOutputVoltage = const Value.absent(),
            Value<double?> acOutputFrequency = const Value.absent(),
            Value<double?> outputApparentPower = const Value.absent(),
            Value<double?> outputActivePower = const Value.absent(),
            Value<double?> loadPercent = const Value.absent(),
            Value<double?> busVoltage = const Value.absent(),
            Value<double?> batteryVoltage = const Value.absent(),
            Value<double?> batteryChargeCurrent = const Value.absent(),
            Value<double?> batteryCapacity = const Value.absent(),
            Value<double?> heatsinkTemp = const Value.absent(),
            Value<double?> pvInputCurrent = const Value.absent(),
            Value<double?> pvInputVoltage = const Value.absent(),
            Value<double?> batteryVoltageScc = const Value.absent(),
            Value<double?> batteryDischargeCurrent = const Value.absent(),
            Value<String?> statusBits = const Value.absent(),
            Value<double?> pvChargingPower = const Value.absent(),
            Value<String?> operatingMode = const Value.absent(),
            Value<String?> warnings = const Value.absent(),
            Value<String?> rawResponse = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InverterLogEntriesCompanion(
            id: id,
            recordedAt: recordedAt,
            gridVoltage: gridVoltage,
            gridFrequency: gridFrequency,
            acOutputVoltage: acOutputVoltage,
            acOutputFrequency: acOutputFrequency,
            outputApparentPower: outputApparentPower,
            outputActivePower: outputActivePower,
            loadPercent: loadPercent,
            busVoltage: busVoltage,
            batteryVoltage: batteryVoltage,
            batteryChargeCurrent: batteryChargeCurrent,
            batteryCapacity: batteryCapacity,
            heatsinkTemp: heatsinkTemp,
            pvInputCurrent: pvInputCurrent,
            pvInputVoltage: pvInputVoltage,
            batteryVoltageScc: batteryVoltageScc,
            batteryDischargeCurrent: batteryDischargeCurrent,
            statusBits: statusBits,
            pvChargingPower: pvChargingPower,
            operatingMode: operatingMode,
            warnings: warnings,
            rawResponse: rawResponse,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime recordedAt,
            Value<double?> gridVoltage = const Value.absent(),
            Value<double?> gridFrequency = const Value.absent(),
            Value<double?> acOutputVoltage = const Value.absent(),
            Value<double?> acOutputFrequency = const Value.absent(),
            Value<double?> outputApparentPower = const Value.absent(),
            Value<double?> outputActivePower = const Value.absent(),
            Value<double?> loadPercent = const Value.absent(),
            Value<double?> busVoltage = const Value.absent(),
            Value<double?> batteryVoltage = const Value.absent(),
            Value<double?> batteryChargeCurrent = const Value.absent(),
            Value<double?> batteryCapacity = const Value.absent(),
            Value<double?> heatsinkTemp = const Value.absent(),
            Value<double?> pvInputCurrent = const Value.absent(),
            Value<double?> pvInputVoltage = const Value.absent(),
            Value<double?> batteryVoltageScc = const Value.absent(),
            Value<double?> batteryDischargeCurrent = const Value.absent(),
            Value<String?> statusBits = const Value.absent(),
            Value<double?> pvChargingPower = const Value.absent(),
            Value<String?> operatingMode = const Value.absent(),
            Value<String?> warnings = const Value.absent(),
            Value<String?> rawResponse = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InverterLogEntriesCompanion.insert(
            id: id,
            recordedAt: recordedAt,
            gridVoltage: gridVoltage,
            gridFrequency: gridFrequency,
            acOutputVoltage: acOutputVoltage,
            acOutputFrequency: acOutputFrequency,
            outputApparentPower: outputApparentPower,
            outputActivePower: outputActivePower,
            loadPercent: loadPercent,
            busVoltage: busVoltage,
            batteryVoltage: batteryVoltage,
            batteryChargeCurrent: batteryChargeCurrent,
            batteryCapacity: batteryCapacity,
            heatsinkTemp: heatsinkTemp,
            pvInputCurrent: pvInputCurrent,
            pvInputVoltage: pvInputVoltage,
            batteryVoltageScc: batteryVoltageScc,
            batteryDischargeCurrent: batteryDischargeCurrent,
            statusBits: statusBits,
            pvChargingPower: pvChargingPower,
            operatingMode: operatingMode,
            warnings: warnings,
            rawResponse: rawResponse,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$InverterLogEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InverterLogEntriesTable,
    InverterLogEntry,
    $$InverterLogEntriesTableFilterComposer,
    $$InverterLogEntriesTableOrderingComposer,
    $$InverterLogEntriesTableAnnotationComposer,
    $$InverterLogEntriesTableCreateCompanionBuilder,
    $$InverterLogEntriesTableUpdateCompanionBuilder,
    (
      InverterLogEntry,
      BaseReferences<_$AppDatabase, $InverterLogEntriesTable, InverterLogEntry>
    ),
    InverterLogEntry,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ApplianceEntriesTableTableManager get applianceEntries =>
      $$ApplianceEntriesTableTableManager(_db, _db.applianceEntries);
  $$BillEntriesTableTableManager get billEntries =>
      $$BillEntriesTableTableManager(_db, _db.billEntries);
  $$OutageEntriesTableTableManager get outageEntries =>
      $$OutageEntriesTableTableManager(_db, _db.outageEntries);
  $$ReminderEntriesTableTableManager get reminderEntries =>
      $$ReminderEntriesTableTableManager(_db, _db.reminderEntries);
  $$InverterLogEntriesTableTableManager get inverterLogEntries =>
      $$InverterLogEntriesTableTableManager(_db, _db.inverterLogEntries);
}
