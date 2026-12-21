import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/inverter_snapshot.dart';
import '../models/inverter_telemetry.dart' show InverterConnectionState;
import '../services/battery_soc_calculator.dart';
import 'inverter_provider.dart';

const String _batterySocStorageKey = 'battery_soc_calculator_v1';

final batterySocProvider =
    AsyncNotifierProvider<BatterySocNotifier, double>(BatterySocNotifier.new);

/// Persists the estimator and supplies the existing BatteryScreen current states.
class BatterySocNotifier extends AsyncNotifier<double> {
  final BatterySocCalculator _calculator = BatterySocCalculator();

  SharedPreferences? _preferences;
  DateTime? _lastProcessedTelemetryAt;

  @override
  Future<double> build() async {
    _preferences = await SharedPreferences.getInstance();

    final saved = _preferences!.getString(_batterySocStorageKey);
    if (saved != null) {
      try {
        final decoded = jsonDecode(saved);
        if (decoded is Map<String, dynamic>) {
          _calculator.restore(decoded);
          _lastProcessedTelemetryAt = _calculator.lastUpdate;
        }
      } on FormatException {
        // Ignore corrupt saved state and start with the calculator default.
      } catch (_) {
        // Invalid preference data must not prevent battery monitoring.
      }
    }

    ref.listen<AsyncValue<InverterSnapshot>>(
      inverterSnapshotProvider,
      (previous, next) {
        final snapshot = next.asData?.value;
        if (snapshot != null) {
          _processSnapshot(snapshot);
        }
      },
    );

    // The MQTT provider may already have received telemetry before this
    // notifier finished restoring its saved SOC.
    final initialSnapshot = ref.read(inverterSnapshotProvider).asData?.value;
    if (initialSnapshot != null) {
      _processSnapshot(initialSnapshot, publishState: false);
    }

    return _calculator.percentage;
  }

  void _processSnapshot(
    InverterSnapshot snapshot, {
    bool publishState = true,
  }) {
    final telemetry = snapshot.telemetry;
    if (telemetry == null) return;

    if (_lastProcessedTelemetryAt != null &&
        !telemetry.recordedAt.isAfter(_lastProcessedTelemetryAt!)) {
      return;
    }

    final mqttService = ref.read(inverterMqttServiceProvider);
    final telemetryAge = DateTime.now().difference(telemetry.recordedAt);
    final live = mqttService.connectionState ==
            InverterConnectionState.connected &&
        snapshot.inverterOnline != false &&
        !telemetryAge.isNegative &&
        telemetryAge <= const Duration(seconds: 30);

    if (!live) return;

    // Keep exactly the same current thresholds already used by BatteryScreen.
    // The calculator receives these states; it does not decide flow direction.
    final isCharging = (telemetry.batteryChargeCurrent ?? 0) > 0.1;
    final isDischarging = (telemetry.batteryDischargeCurrent ?? 0) > 0.1;

    final voltage = telemetry.batteryVoltage;
    if (voltage == null) return;

    _calculator.update(
      batteryVoltage: voltage,
      isCharging: isCharging,
      isDischarging: isDischarging,
      chargingCurrent: telemetry.batteryChargeCurrent ?? 0,
      dischargingCurrent: telemetry.batteryDischargeCurrent ?? 0,
      timestamp: telemetry.recordedAt,
    );

    _lastProcessedTelemetryAt = telemetry.recordedAt;
    unawaited(_persist());

    if (publishState) {
      state = AsyncData(_calculator.percentage);
    }
  }

  Future<void> _persist() async {
    final preferences = _preferences;
    if (preferences == null) return;
    try {
      await preferences.setString(
        _batterySocStorageKey,
        jsonEncode(_calculator.toJson()),
      );
    } catch (_) {
      // Keep live SOC available if local preference storage temporarily fails.
    }
  }
}
