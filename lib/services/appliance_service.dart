import 'sync_deletion_queue.dart';
import '../database/app_database.dart';
import '../models/appliance.dart';
import 'package:drift/drift.dart';

class ApplianceService {
  final AppDatabase database;

  ApplianceService(this.database);

  Future<List<Appliance>> getAppliances() async {
    final rows = await database.select(
      database.applianceEntries,
    ).get();

    return rows.map((row) {
      return Appliance(
        id: row.id,
        name: row.name,
        watts: row.watts,
        hoursPerDay: row.hoursPerDay,
        isOn: row.isOn,
      );
    }).toList();
  }

  Future<void> addAppliance(Appliance appliance) async {
    await database.into(database.applianceEntries).insert(
      ApplianceEntriesCompanion.insert(
        id: appliance.id,
        name: appliance.name,
        watts: appliance.watts,
        hoursPerDay: appliance.hoursPerDay,
        isOn: appliance.isOn,
      ),
    );
  }

  Future<void> updateAppliance(Appliance appliance) async {
    await (database.update(database.applianceEntries)
      ..where((table) => table.id.equals(appliance.id)))
        .write(
      ApplianceEntriesCompanion(
        name: Value(appliance.name),
        watts: Value(appliance.watts),
        hoursPerDay: Value(appliance.hoursPerDay),
        isOn: Value(appliance.isOn),
      ),
    );
  }

  Future<void> deleteAppliance(String id) async {
    await (database.delete(database.applianceEntries)..where((t) => t.id.equals(id))).go();
    await SyncDeletionQueue.add('appliances', id);
  }
}