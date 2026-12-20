import 'inverter_telemetry.dart';

/// Whether energy is confirmed to be moving along one connection.
enum FlowStatus {
  /// Telemetry proves energy is moving.
  active,

  /// Telemetry proves nothing is moving.
  inactive,

  /// Telemetry cannot establish either way (missing, stale or conflicting).
  unknown,
}

/// Direction relative to the inverter. Only meaningful for active flows.
enum FlowDirection { towardInverter, awayFromInverter }

/// The state of one connection in the energy diagram.
class EnergyFlow {
  const EnergyFlow._(this.status, this.direction, this.label);

  const EnergyFlow.active(FlowDirection direction, String label)
      : this._(FlowStatus.active, direction, label);

  const EnergyFlow.inactive(String label)
      : this._(FlowStatus.inactive, null, label);

  const EnergyFlow.unknown([String label = 'Unknown'])
      : this._(FlowStatus.unknown, null, label);

  final FlowStatus status;
  final FlowDirection? direction;
  final String label;

  bool get isActive => status == FlowStatus.active;
}

/// Operating mode reported by QMOD (`inverter/mode`).
enum InverterMode {
  powerOn('Power on'),
  standby('Standby'),
  line('Line mode'),
  battery('Battery mode'),
  bypass('Bypass'),
  fault('Fault'),
  powerSaving('Power saving'),
  shutdown('Shutdown'),
  unknown('Unknown');

  const InverterMode(this.label);
  final String label;

  /// Accepts either the raw PI30 letter (`L`, `B`, ...) or a descriptive word.
  static InverterMode parse(String? raw) {
    final value = raw?.trim().toLowerCase() ?? '';
    if (value.isEmpty) return InverterMode.unknown;

    if (value.length == 1) {
      switch (value) {
        case 'p':
          return InverterMode.powerOn;
        case 's':
          return InverterMode.standby;
        case 'l':
          return InverterMode.line;
        case 'b':
          return InverterMode.battery;
        case 'y':
          return InverterMode.bypass;
        case 'f':
          return InverterMode.fault;
        case 'h':
          return InverterMode.powerSaving;
        case 'd':
          return InverterMode.shutdown;
        default:
          return InverterMode.unknown;
      }
    }

    if (value.contains('bypass')) return InverterMode.bypass;
    if (value.contains('line')) return InverterMode.line;
    if (value.contains('batt')) return InverterMode.battery;
    if (value.contains('standby')) return InverterMode.standby;
    if (value.contains('fault')) return InverterMode.fault;
    if (value.contains('saving')) return InverterMode.powerSaving;
    if (value.contains('shutdown')) return InverterMode.shutdown;
    if (value.contains('power on') || value.contains('poweron')) {
      return InverterMode.powerOn;
    }
    return InverterMode.unknown;
  }
}

/// Derives energy-flow states from real telemetry only.
///
/// Rules (nothing here is inferred from a voltage alone):
/// * Solar: PV charging power or PV input current above zero.
/// * Battery: charge current above zero = charging, discharge current above
///   zero = discharging, both measured as zero = idle.
/// * Load: measured AC output active power (apparent power as a fallback).
/// * Grid: only "grid -> inverter", and only when the inverter reports Line or
///   Bypass mode, or the PI30 AC-charging status bit is set. Export is never
///   shown because the telemetry has no export measurement.
///
/// When the data is not live (MQTT down, inverter offline, stale packet) every
/// flow is reported as unknown.
class InverterFlowAnalysis {
  const InverterFlowAnalysis({
    required this.mode,
    required this.solar,
    required this.battery,
    required this.grid,
    required this.load,
    required this.gridPresent,
    required this.acCharging,
  });

  /// Grid voltage below this is treated as "no utility detected".
  static const double gridPresentVoltage = 80;

  final InverterMode mode;
  final EnergyFlow solar;
  final EnergyFlow battery;
  final EnergyFlow grid;
  final EnergyFlow load;

  /// Utility detected from the measured grid voltage; null when unmeasured.
  final bool? gridPresent;

  /// PI30 QPIGS device-status bit b0; null when the bits are unavailable.
  final bool? acCharging;

  bool get anyActive =>
      solar.isActive || battery.isActive || grid.isActive || load.isActive;

  factory InverterFlowAnalysis.evaluate({
    required InverterTelemetry? telemetry,
    required String? modeText,
    required bool live,
  }) {
    final mode = InverterMode.parse(modeText);
    final acCharging = _statusBit(telemetry?.statusBits, 0);
    final gridVoltage = telemetry?.gridVoltage;
    final gridPresent =
        gridVoltage == null ? null : gridVoltage >= gridPresentVoltage;

    if (telemetry == null || !live) {
      return InverterFlowAnalysis(
        mode: mode,
        solar: const EnergyFlow.unknown(),
        battery: const EnergyFlow.unknown(),
        grid: const EnergyFlow.unknown(),
        load: const EnergyFlow.unknown(),
        gridPresent: gridPresent,
        acCharging: acCharging,
      );
    }

    return InverterFlowAnalysis(
      mode: mode,
      solar: _solar(telemetry),
      battery: _battery(telemetry),
      grid: _grid(
        mode: mode,
        acCharging: acCharging,
        gridPresent: gridPresent,
      ),
      load: _load(telemetry),
      gridPresent: gridPresent,
      acCharging: acCharging,
    );
  }

  static bool _positive(double? value) => value != null && value > 0;

  static EnergyFlow _solar(InverterTelemetry t) {
    final readings = <double?>[t.pvChargingPower, t.pvInputCurrent];
    if (readings.any(_positive)) {
      return const EnergyFlow.active(FlowDirection.towardInverter, 'Generating');
    }
    if (readings.every((value) => value == null)) {
      return const EnergyFlow.unknown();
    }
    return const EnergyFlow.inactive('No PV power');
  }

  static EnergyFlow _battery(InverterTelemetry t) {
    final charge = t.batteryChargeCurrent;
    final discharge = t.batteryDischargeCurrent;

    if (_positive(charge) && _positive(discharge)) {
      return const EnergyFlow.unknown('Conflicting readings');
    }
    if (_positive(charge)) {
      return const EnergyFlow.active(FlowDirection.awayFromInverter, 'Charging');
    }
    if (_positive(discharge)) {
      return const EnergyFlow.active(
        FlowDirection.towardInverter,
        'Discharging',
      );
    }
    // Both currents must be measured as zero before we call the battery idle.
    if (charge != null && discharge != null) {
      return const EnergyFlow.inactive('Idle');
    }
    return const EnergyFlow.unknown();
  }

  static EnergyFlow _load(InverterTelemetry t) {
    final power = t.outputActivePower ?? t.outputApparentPower;
    if (power == null) return const EnergyFlow.unknown();
    if (power > 0) {
      return const EnergyFlow.active(
        FlowDirection.awayFromInverter,
        'Supplying load',
      );
    }
    return const EnergyFlow.inactive('No load');
  }

  static EnergyFlow _grid({
    required InverterMode mode,
    required bool? acCharging,
    required bool? gridPresent,
  }) {
    final supplying =
        mode == InverterMode.line || mode == InverterMode.bypass;

    // A utility reading near zero contradicts "grid is supplying".
    if (gridPresent == false) {
      return supplying || acCharging == true
          ? const EnergyFlow.unknown('Conflicting readings')
          : const EnergyFlow.inactive('Grid unavailable');
    }

    if (supplying && acCharging == true) {
      return const EnergyFlow.active(
        FlowDirection.towardInverter,
        'Load + charging',
      );
    }
    if (supplying) {
      return const EnergyFlow.active(
        FlowDirection.towardInverter,
        'Supplying load',
      );
    }
    if (acCharging == true) {
      return const EnergyFlow.active(
        FlowDirection.towardInverter,
        'Charging battery',
      );
    }
    if (mode != InverterMode.unknown) {
      return const EnergyFlow.inactive('Not in use');
    }
    return const EnergyFlow.unknown();
  }

  /// PI30 device status is eight characters, `b7 ... b0`, left to right.
  /// Returns null unless the value is a clean eight-character bit string.
  static bool? _statusBit(String? bits, int bit) {
    if (bits == null) return null;
    final value = bits.trim();
    if (value.length != 8 || !RegExp(r'^[01]{8}$').hasMatch(value)) {
      return null;
    }
    return value[7 - bit] == '1';
  }
}
