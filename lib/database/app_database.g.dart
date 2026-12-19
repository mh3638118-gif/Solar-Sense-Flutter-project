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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ApplianceEntriesTable applianceEntries =
      $ApplianceEntriesTable(this);
  late final $BillEntriesTable billEntries = $BillEntriesTable(this);
  late final $OutageEntriesTable outageEntries = $OutageEntriesTable(this);
  late final $ReminderEntriesTable reminderEntries =
      $ReminderEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [applianceEntries, billEntries, outageEntries, reminderEntries];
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
}
