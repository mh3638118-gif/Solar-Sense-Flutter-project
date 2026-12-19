
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../services/pocketbase_service.dart';

final pocketBaseProvider = FutureProvider<PocketBaseService>((ref) async {
  return PocketBaseService.create();
});

final authStateProvider = StateProvider<bool>((ref) => false);
