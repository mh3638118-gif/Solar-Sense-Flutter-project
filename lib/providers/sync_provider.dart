import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import 'backend_provider.dart';
import '../services/sync_service.dart';

final syncProvider = FutureProvider<void>((ref) async {
  final backend = await ref.watch(pocketBaseProvider.future);
  await SyncService(ref.watch(databaseProvider), backend).syncAll();
});
