
import 'package:drift/drift.dart';

// Version-2 local history table; records are retained until the user removes them.
class InverterLogEntries extends Table {
  TextColumn get id => text()();

  DateTimeColumn get recordedAt => dateTime()();

  RealColumn get gridVoltage => real().nullable()();

  RealColumn get gridFrequency => real().nullable()();

  RealColumn get acOutputVoltage => real().nullable()();

  RealColumn get acOutputFrequency => real().nullable()();

  RealColumn get outputApparentPower => real().nullable()();

  RealColumn get outputActivePower => real().nullable()();

  RealColumn get loadPercent => real().nullable()();

  RealColumn get busVoltage => real().nullable()();

  RealColumn get batteryVoltage => real().nullable()();

  RealColumn get batteryChargeCurrent => real().nullable()();

  RealColumn get batteryCapacity => real().nullable()();

  RealColumn get heatsinkTemp => real().nullable()();

  RealColumn get pvInputCurrent => real().nullable()();

  RealColumn get pvInputVoltage => real().nullable()();

  RealColumn get batteryVoltageScc => real().nullable()();

  RealColumn get batteryDischargeCurrent => real().nullable()();

  TextColumn get statusBits => text().nullable()();

  RealColumn get pvChargingPower => real().nullable()();

  TextColumn get operatingMode => text().nullable()();

  TextColumn get warnings => text().nullable()();

  TextColumn get rawResponse => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
