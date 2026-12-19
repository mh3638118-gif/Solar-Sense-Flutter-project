import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/appliances.dart';
import 'tables/bills.dart';
import 'tables/outages.dart';
import 'tables/reminders.dart';

part 'app_database.g.dart';

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'solar_sense',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}

@DriftDatabase(
  tables: [
    ApplianceEntries,
    BillEntries,
    OutageEntries,
    ReminderEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}