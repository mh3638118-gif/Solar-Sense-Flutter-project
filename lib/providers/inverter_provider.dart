import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../database/database_provider.dart';
import '../models/inverter_snapshot.dart';
import '../models/inverter_telemetry.dart';
import '../services/inverter_log_service.dart';
import '../services/inverter_mqtt_service.dart';

final inverterLogServiceProvider = Provider<InverterLogService>((ref) {
  return InverterLogService(ref.watch(databaseProvider));
});

final inverterMqttServiceProvider = Provider<InverterMqttService>((ref) {
  final service = InverterMqttService(ref.watch(inverterLogServiceProvider));
  unawaited(service.connect());
  ref.onDispose(() => unawaited(service.dispose()));
  return service;
});

final inverterConnectionProvider =
    StreamProvider<InverterConnectionState>((ref) {
  return ref.watch(inverterMqttServiceProvider).connectionChanges;
});

final inverterSnapshotProvider = StreamProvider<InverterSnapshot>((ref) {
  return ref.watch(inverterMqttServiceProvider).snapshotChanges;
});

final inverterLatestLogProvider = StreamProvider<InverterLogEntry?>((ref) {
  return ref.watch(inverterLogServiceProvider).watchLatest();
});

final inverterHistoryProvider =
    StreamProvider.family<List<InverterChartPoint>, InverterHistoryPeriod>(
  (ref, period) {
    final since = DateTime.now().subtract(period.duration);
    return ref.watch(inverterLogServiceProvider).watchChartHistory(
      since: since, period: period.duration);
  },
);

final inverterDailyEnergyProvider =
    StreamProvider.family<List<DailyEnergyPoint>, int>((ref, days) {
  final since = DateTime.now().subtract(Duration(days: days));
  return ref.watch(inverterLogServiceProvider).watchDailyEnergy(since: since);
});
