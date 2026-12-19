import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import '../models/bill.dart';
import '../services/bill_service.dart';

class BillNotifier extends AsyncNotifier<List<Bill>> {
  late BillService service;

  @override
  Future<List<Bill>> build() async {
    service = BillService(ref.watch(databaseProvider));
    return service.getBills();
  }

  Future<void> addBill(Bill b) async {
    await service.addBill(b);
    state = AsyncData(await service.getBills());
  }

  Future<void> removeBill(String id) async {
    await service.deleteBill(id);
    state = AsyncData(await service.getBills());
  }
}

final billProvider = AsyncNotifierProvider<BillNotifier, List<Bill>>(
  BillNotifier.new,
);
