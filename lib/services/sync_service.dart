import '../database/app_database.dart';
import 'pocketbase_service.dart';
import 'sync_deletion_queue.dart';

class SyncService {
  final AppDatabase db;
  final PocketBaseService backend;

  SyncService(this.db, this.backend);

  Future<void> syncAll() async {
    if (!backend.isAuthenticated) return;
    await _processDeletions();
    await _syncAppliances();
    await _syncBills();
    await _syncOutages();
    await _syncReminders();
  }

  Future<void> _processDeletions() async {
    final pending = await SyncDeletionQueue.read();
    for (final item in pending) {
      final collectionName = item['collection'] as String;
      final localId = item['localId'] as String;
      try {
        final collection = backend.client.collection(collectionName);
        final record = await collection.getFirstListItem(
          "localId = '${localId.replaceAll("'", "\\'")}'",
        );
        await collection.delete(record.id);
        await SyncDeletionQueue.remove(item);
      } catch (_) {
        // Keep it queued and retry on the next sync.
      }
    }
  }

  Future<void> _syncAppliances() async {
    final collection = backend.client.collection('appliances');
    final rows = await db.select(db.applianceEntries).get();
    for (final row in rows) {
      final body = {
        'user': backend.userId,
        'localId': row.id,
        'name': row.name,
        'watts': row.watts,
        'hoursPerDay': row.hoursPerDay,
        'isOn': row.isOn,
      };
      await _upsert(collection, row.id, body);
    }
    final remote = await collection.getFullList();
    for (final r in remote) {
      final d = r.data;
      await db
          .into(db.applianceEntries)
          .insertOnConflictUpdate(
            ApplianceEntriesCompanion.insert(
              id: d['localId'] as String,
              name: d['name'] as String,
              watts: (d['watts'] as num).toDouble(),
              hoursPerDay: (d['hoursPerDay'] as num).toDouble(),
              isOn: d['isOn'] as bool,
            ),
          );
    }
  }

  Future<void> _syncBills() async {
    final collection = backend.client.collection('electricity_bills');
    final rows = await db.select(db.billEntries).get();
    for (final row in rows) {
      await _upsert(collection, row.id, {
        'user': backend.userId,
        'localId': row.id,
        'units': row.units,
        'ratePerUnit': row.ratePerUnit,
        'totalAmount': row.totalAmount,
        'date': row.date.toUtc().toIso8601String(),
      });
    }
    final remote = await collection.getFullList();
    for (final r in remote) {
      final d = r.data;
      await db
          .into(db.billEntries)
          .insertOnConflictUpdate(
            BillEntriesCompanion.insert(
              id: d['localId'] as String,
              units: (d['units'] as num).toDouble(),
              ratePerUnit: (d['ratePerUnit'] as num).toDouble(),
              totalAmount: (d['totalAmount'] as num).toDouble(),
              date: DateTime.parse(d['date'] as String).toLocal(),
            ),
          );
    }
  }

  Future<void> _syncOutages() async {
    final collection = backend.client.collection('power_outages');
    final rows = await db.select(db.outageEntries).get();
    for (final row in rows) {
      await _upsert(collection, row.id, {
        'user': backend.userId,
        'localId': row.id,
        'startTime': row.startTime.toUtc().toIso8601String(),
        'endTime': row.endTime.toUtc().toIso8601String(),
      });
    }
    final remote = await collection.getFullList();
    for (final r in remote) {
      final d = r.data;
      await db
          .into(db.outageEntries)
          .insertOnConflictUpdate(
            OutageEntriesCompanion.insert(
              id: d['localId'] as String,
              startTime: DateTime.parse(d['startTime'] as String).toLocal(),
              endTime: DateTime.parse(d['endTime'] as String).toLocal(),
            ),
          );
    }
  }

  Future<void> _syncReminders() async {
    final collection = backend.client.collection('reminders');
    final rows = await db.select(db.reminderEntries).get();
    for (final row in rows) {
      await _upsert(collection, row.id, {
        'user': backend.userId,
        'localId': row.id,
        'title': row.title,
        'description': row.description,
        'date': row.date.toUtc().toIso8601String(),
      });
    }
    final remote = await collection.getFullList();
    for (final r in remote) {
      final d = r.data;
      await db
          .into(db.reminderEntries)
          .insertOnConflictUpdate(
            ReminderEntriesCompanion.insert(
              id: d['localId'] as String,
              title: d['title'] as String,
              description: d['description'] as String,
              date: DateTime.parse(d['date'] as String).toLocal(),
            ),
          );
    }
  }

  Future<void> _upsert(
    dynamic collection,
    String localId,
    Map<String, dynamic> body,
  ) async {
    try {
      final existing = await collection.getFirstListItem(
        'localId = \'${localId.replaceAll("'", "\\\\'")}\'',
      );
      await collection.update(existing.id, body: body);
    } catch (_) {
      await collection.create(body: body);
    }
  }
}
