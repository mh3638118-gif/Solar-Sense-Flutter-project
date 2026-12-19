import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import '../models/outage.dart';
import '../services/outage_service.dart';

class OutageNotifier extends AsyncNotifier<List<Outage>> {
  late OutageService service;

  @override
  Future<List<Outage>> build() async {
    service = OutageService(ref.watch(databaseProvider));
    return service.getOutages();
  }

  Future<void> addOutage(Outage o) async {
    await service.addOutage(o);
    state = AsyncData(await service.getOutages());
  }

  Future<void> removeOutage(String id) async {
    await service.deleteOutage(id);
    state = AsyncData(await service.getOutages());
  }
}

final outageProvider = AsyncNotifierProvider<OutageNotifier, List<Outage>>(
  OutageNotifier.new,
);
