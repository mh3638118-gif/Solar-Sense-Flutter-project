import 'package:drift/drift.dart';

class ApplianceEntries extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  RealColumn get watts => real()();

  RealColumn get hoursPerDay => real()();

  BoolColumn get isOn => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}