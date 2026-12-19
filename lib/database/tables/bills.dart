import 'package:drift/drift.dart';

class BillEntries extends Table {
  TextColumn get id => text()();

  RealColumn get units => real()();

  RealColumn get ratePerUnit => real()();

  RealColumn get totalAmount => real()();

  DateTimeColumn get date => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}