import 'sync_deletion_queue.dart';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/outage.dart';

class OutageService {
  final AppDatabase database;

  OutageService(this.database);

  static Duration calculateDuration(Outage outage) =>
      outage.endTime.difference(outage.startTime);

  static String formatDuration(Outage outage) {
    final d = calculateDuration(outage);
    return '${d.inHours} hours ${d.inMinutes.remainder(60)} minutes';
  }

  Future<List<Outage>> getOutages() async {
    final rows = await (database.select(
      database.outageEntries,
    )..orderBy([(t) => OrderingTerm.desc(t.startTime)])).get();
    return rows
        .map(
          (r) => Outage(id: r.id, startTime: r.startTime, endTime: r.endTime),
        )
        .toList();
  }

  Future<void> addOutage(Outage o) async => database
      .into(database.outageEntries)
      .insert(
        OutageEntriesCompanion.insert(
          id: o.id,
          startTime: o.startTime,
          endTime: o.endTime,
        ),
      );

  Future<void> deleteOutage(String id) async {
    await (database.delete(
      database.outageEntries,
    )..where((t) => t.id.equals(id))).go();
    await SyncDeletionQueue.add('power_outages', id);
  }
}
