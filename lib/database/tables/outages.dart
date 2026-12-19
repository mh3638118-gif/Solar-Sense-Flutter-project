import 'package:drift/drift.dart';

class OutageEntries extends Table {
  TextColumn get id => text()();

  DateTimeColumn get startTime => dateTime()();

  DateTimeColumn get endTime => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}