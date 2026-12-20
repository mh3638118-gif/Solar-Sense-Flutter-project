
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/appliances.dart';
import 'tables/bills.dart';
import 'tables/outages.dart';
import 'tables/reminders.dart';
import 'tables/inverter_logs.dart';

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
    InverterLogEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(inverterLogEntries);
      }
    },
    // Indexing the timestamp keeps history lookups efficient as logs grow.
    beforeOpen: (details) async {
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_inverter_logs_recorded_at '
        'ON inverter_log_entries (recorded_at)',
      );
    },
  );
}
