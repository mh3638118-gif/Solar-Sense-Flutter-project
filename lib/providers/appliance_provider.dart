import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import '../models/appliance.dart';
import '../services/appliance_service.dart';

class ApplianceNotifier extends AsyncNotifier<List<Appliance>> {
  late ApplianceService service;

  @override
  Future<List<Appliance>> build() async {
    service = ApplianceService(ref.watch(databaseProvider));
    return service.getAppliances();
  }

  Future<void> addAppliance(Appliance a) async {
    await service.addAppliance(a);
    state = AsyncData(await service.getAppliances());
  }

  Future<void> toggleAppliance(Appliance a) async {
    await service.updateAppliance(a.copyWith(isOn: !a.isOn));
    state = AsyncData(await service.getAppliances());
  }

  Future<void> removeAppliance(String id) async {
    await service.deleteAppliance(id);
    state = AsyncData(await service.getAppliances());
  }
}

final applianceProvider =
    AsyncNotifierProvider<ApplianceNotifier, List<Appliance>>(
      ApplianceNotifier.new,
    );
