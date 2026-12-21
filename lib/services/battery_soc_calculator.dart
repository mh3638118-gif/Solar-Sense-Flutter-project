import 'dart:convert';

/// Coulomb-counting state-of-charge estimator.
///
/// This class is deliberately independent of Flutter, UI, storage and backend
/// code. The caller supplies the inverter's already-determined charge states.
class BatterySocCalculator {
  BatterySocCalculator({
    this.capacityAh = 100.0,
    this.fullVoltage = 28.4,
    this.minimumVoltage = 22.4,
    double initialSoc = 100.0,
    this.fullChargeCurrentThreshold = 6.0,
    this.fullChargeConfirmationDuration = const Duration(minutes: 5),
  }) : remainingAh = capacityAh * initialSoc / 100.0;

  final double capacityAh;
  final double fullVoltage;
  final double minimumVoltage;
  final double fullChargeCurrentThreshold;
  final Duration fullChargeConfirmationDuration;

  double remainingAh;
  DateTime? lastUpdate;
  DateTime? _fullChargeConditionSince;

  double get percentage =>
      ((remainingAh / capacityAh) * 100).clamp(0.0, 100.0).toDouble();

  /// Integrates measured current over time.
  ///
  /// A high battery voltage alone never sets SOC to 100%. Full-charge
  /// synchronization requires the battery to remain at/above [fullVoltage]
  /// while the existing charging state is active and charging current has
  /// tapered to [fullChargeCurrentThreshold] or below for the full
  /// confirmation duration.
  double update({
    required double batteryVoltage,
    required bool isCharging,
    required bool isDischarging,
    required double chargingCurrent,
    required double dischargingCurrent,
    DateTime? timestamp,
  }) {
    final now = timestamp ?? DateTime.now();

    // Do not treat a long telemetry outage as continuous termination.
    if (lastUpdate != null &&
        now.difference(lastUpdate!) > const Duration(seconds: 30)) {
      _fullChargeConditionSince = null;
    }

    final confirmsTermination = isCharging &&
        !isDischarging &&
        batteryVoltage >= fullVoltage &&
        chargingCurrent >= 0 &&
        chargingCurrent <= fullChargeCurrentThreshold;

    if (confirmsTermination) {
      _fullChargeConditionSince ??= now;
      if (now.difference(_fullChargeConditionSince!) >=
          fullChargeConfirmationDuration) {
        remainingAh = capacityAh;
        lastUpdate = now;
        _fullChargeConditionSince = null;
        return percentage;
      }
    } else {
      _fullChargeConditionSince = null;
    }

    if (lastUpdate == null) {
      lastUpdate = now;
      return percentage;
    }

    final elapsedHours =
        now.difference(lastUpdate!).inMilliseconds / 3600000.0;
    lastUpdate = now;

    // Ignore duplicate, out-of-order and unusually long telemetry gaps.
    if (elapsedHours <= 0 || elapsedHours > 0.1) {
      return percentage;
    }

    if (isCharging && !isDischarging && chargingCurrent.isFinite) {
      remainingAh += chargingCurrent.clamp(0.0, double.infinity).toDouble() *
          elapsedHours *
          0.95;
    } else if (isDischarging &&
        !isCharging &&
        dischargingCurrent.isFinite) {
      remainingAh -= dischargingCurrent.clamp(0.0, double.infinity).toDouble() *
          elapsedHours;
    }

    remainingAh = remainingAh.clamp(0.0, capacityAh).toDouble();
    return percentage;
  }

  Map<String, dynamic> toJson() => {
        'remainingAh': remainingAh,
        'percentage': percentage,
        'lastUpdate': lastUpdate?.toIso8601String(),
        'fullChargeConditionSince':
            _fullChargeConditionSince?.toIso8601String(),
      };

  void restore(Map<String, dynamic> data) {
    final savedAh = data['remainingAh'];
    if (savedAh is num && savedAh.isFinite) {
      remainingAh = savedAh.toDouble().clamp(0.0, capacityAh).toDouble();
    }

    final savedTime = data['lastUpdate'];
    if (savedTime is String && savedTime.isNotEmpty) {
      lastUpdate = DateTime.tryParse(savedTime);
    }

    final confirmationTime = data['fullChargeConditionSince'];
    if (confirmationTime is String && confirmationTime.isNotEmpty) {
      _fullChargeConditionSince = DateTime.tryParse(confirmationTime);
    }
  }

  void setFull() {
    remainingAh = capacityAh;
    _fullChargeConditionSince = null;
  }

  void setEmpty() {
    remainingAh = 0;
    _fullChargeConditionSince = null;
  }

  /// Convenience for callers persisting the calculator as a JSON string.
  String encode() => jsonEncode(toJson());
}
