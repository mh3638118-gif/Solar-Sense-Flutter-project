import 'package:drift/drift.dart' show Value;

import '../database/app_database.dart';

/// Parsed measurements from one `inverter/state` MQTT message.
class InverterTelemetry {
  const InverterTelemetry({
    required this.recordedAt,
    required this.rawResponse,
    this.gridVoltage,
    this.gridFrequency,
    this.acOutputVoltage,
    this.acOutputFrequency,
    this.outputApparentPower,
    this.outputActivePower,
    this.loadPercent,
    this.busVoltage,
    this.batteryVoltage,
    this.batteryChargeCurrent,
    this.batteryCapacity,
    this.heatsinkTemp,
    this.pvInputCurrent,
    this.pvInputVoltage,
    this.batteryVoltageScc,
    this.batteryDischargeCurrent,
    this.statusBits,
    this.pvChargingPower,
  });

  final DateTime recordedAt;
  final String rawResponse;
  final double? gridVoltage;
  final double? gridFrequency;
  final double? acOutputVoltage;
  final double? acOutputFrequency;
  final double? outputApparentPower;
  final double? outputActivePower;
  final double? loadPercent;
  final double? busVoltage;
  final double? batteryVoltage;
  final double? batteryChargeCurrent;
  final double? batteryCapacity;
  final double? heatsinkTemp;
  final double? pvInputCurrent;
  final double? pvInputVoltage;
  final double? batteryVoltageScc;
  final double? batteryDischargeCurrent;
  final String? statusBits;
  final double? pvChargingPower;

  static double? _number(dynamic value) {
    if (value is num) {
      final result = value.toDouble();
      return result.isFinite ? result : null;
    }
    if (value is String) {
      final result = double.tryParse(value.trim());
      return result != null && result.isFinite ? result : null;
    }
    return null;
  }

  static String? _string(dynamic value) {
    if (value == null) return null;
    final result = value.toString().trim();
    return result.isEmpty ? null : result;
  }

  /// Returns null for empty objects or payloads without numeric measurements.
  static InverterTelemetry? tryParse(
    Map<String, dynamic> json, {
    required DateTime recordedAt,
    required String rawResponse,
  }) {
    final telemetry = InverterTelemetry(
      recordedAt: recordedAt,
      rawResponse: rawResponse,
      gridVoltage: _number(json['grid_voltage']),
      gridFrequency: _number(json['grid_frequency']),
      acOutputVoltage: _number(json['ac_output_voltage']),
      acOutputFrequency: _number(json['ac_output_frequency']),
      outputApparentPower: _number(json['output_apparent_power']),
      outputActivePower: _number(json['output_active_power']),
      loadPercent: _number(json['load_percent']),
      busVoltage: _number(json['bus_voltage']),
      batteryVoltage: _number(json['battery_voltage']),
      batteryChargeCurrent: _number(json['battery_charge_current']),
      batteryCapacity: _number(json['battery_capacity']),
      heatsinkTemp: _number(json['heatsink_temp']),
      pvInputCurrent: _number(json['pv_input_current']),
      pvInputVoltage: _number(json['pv_input_voltage']),
      batteryVoltageScc: _number(json['battery_voltage_scc']),
      batteryDischargeCurrent: _number(json['battery_discharge_current']),
      statusBits: _string(json['status_bits']),
      pvChargingPower: _number(json['pv_charging_power']),
    );

    final hasMeasurement = <double?>[
      telemetry.gridVoltage,
      telemetry.gridFrequency,
      telemetry.acOutputVoltage,
      telemetry.acOutputFrequency,
      telemetry.outputApparentPower,
      telemetry.outputActivePower,
      telemetry.loadPercent,
      telemetry.busVoltage,
      telemetry.batteryVoltage,
      telemetry.batteryChargeCurrent,
      telemetry.batteryCapacity,
      telemetry.heatsinkTemp,
      telemetry.pvInputCurrent,
      telemetry.pvInputVoltage,
      telemetry.batteryVoltageScc,
      telemetry.batteryDischargeCurrent,
      telemetry.pvChargingPower,
    ].any((value) => value != null);

    return hasMeasurement ? telemetry : null;
  }

  InverterLogEntriesCompanion toCompanion({
    required String id,
    String? operatingMode,
    String? warnings,
  }) {
    return InverterLogEntriesCompanion.insert(
      id: id,
      recordedAt: recordedAt,
      gridVoltage: Value(gridVoltage),
      gridFrequency: Value(gridFrequency),
      acOutputVoltage: Value(acOutputVoltage),
      acOutputFrequency: Value(acOutputFrequency),
      outputApparentPower: Value(outputApparentPower),
      outputActivePower: Value(outputActivePower),
      loadPercent: Value(loadPercent),
      busVoltage: Value(busVoltage),
      batteryVoltage: Value(batteryVoltage),
      batteryChargeCurrent: Value(batteryChargeCurrent),
      batteryCapacity: Value(batteryCapacity),
      heatsinkTemp: Value(heatsinkTemp),
      pvInputCurrent: Value(pvInputCurrent),
      pvInputVoltage: Value(pvInputVoltage),
      batteryVoltageScc: Value(batteryVoltageScc),
      batteryDischargeCurrent: Value(batteryDischargeCurrent),
      statusBits: Value(statusBits),
      pvChargingPower: Value(pvChargingPower),
      operatingMode: Value(operatingMode),
      warnings: Value(warnings),
      rawResponse: Value(rawResponse),
    );
  }
}

/// Connection states are deliberately separate from inverter online status.
enum InverterConnectionState { disconnected, connecting, connected, error }

/// Periods available on the local history screen.
enum InverterHistoryPeriod {
  hour('Last hour', Duration(hours: 1)),
  sixHours('Last 6 hours', Duration(hours: 6)),
  day('Last 24 hours', Duration(hours: 24)),
  week('Last 7 days', Duration(days: 7)),
  month('Last 30 days', Duration(days: 30));

  const InverterHistoryPeriod(this.label, this.duration);
  final String label;
  final Duration duration;
}

enum InverterMetric {
  batteryVoltage('Battery voltage', 'V'),
  pvChargingPower('PV charging power', 'W'),
  outputActivePower('AC output active power', 'W'),
  loadPercent('Load percentage', '%'),
  batteryChargeCurrent('Battery charging current', 'A');

  const InverterMetric(this.label, this.unit);
  final String label;
  final String unit;

  double? valueOf(InverterChartPoint row) {
    switch (this) {
      case InverterMetric.batteryVoltage:
        return row.batteryVoltage;
      case InverterMetric.pvChargingPower:
        return row.pvChargingPower;
      case InverterMetric.outputActivePower:
        return row.outputActivePower;
      case InverterMetric.loadPercent:
        return row.loadPercent;
      case InverterMetric.batteryChargeCurrent:
        return row.batteryChargeCurrent;
    }
  }
}


/// Downsampled chart row; averaging is performed in SQLite, not in the UI.
class InverterChartPoint {
  const InverterChartPoint({
    required this.recordedAt,
    this.batteryVoltage,
    this.pvChargingPower,
    this.outputActivePower,
    this.loadPercent,
    this.batteryChargeCurrent,
  });

  final DateTime recordedAt;
  final double? batteryVoltage;
  final double? pvChargingPower;
  final double? outputActivePower;
  final double? loadPercent;
  final double? batteryChargeCurrent;
}
