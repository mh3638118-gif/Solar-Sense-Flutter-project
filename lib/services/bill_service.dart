import 'sync_deletion_queue.dart';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/bill.dart';

class BillService {
  final AppDatabase database;

  BillService(this.database);

  static double calculateBill(double units, double ratePerUnit) {
    if (units < 0 || ratePerUnit < 0) return 0;
    return units * ratePerUnit;
  }

  Future<List<Bill>> getBills() async {
    final rows = await (database.select(
      database.billEntries,
    )..orderBy([(t) => OrderingTerm.desc(t.date)])).get();
    return rows
        .map(
          (r) => Bill(
            id: r.id,
            units: r.units,
            ratePerUnit: r.ratePerUnit,
            totalAmount: r.totalAmount,
            date: r.date,
          ),
        )
        .toList();
  }

  Future<void> addBill(Bill b) async => database
      .into(database.billEntries)
      .insert(
        BillEntriesCompanion.insert(
          id: b.id,
          units: b.units,
          ratePerUnit: b.ratePerUnit,
          totalAmount: b.totalAmount,
          date: b.date,
        ),
      );

  Future<void> deleteBill(String id) async {
    await (database.delete(
      database.billEntries,
    )..where((t) => t.id.equals(id))).go();
    await SyncDeletionQueue.add('electricity_bills', id);
  }
}
