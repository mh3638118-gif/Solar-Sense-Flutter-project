import 'inverter_telemetry.dart';

/// Latest live state and retained static information received from the broker.
class InverterSnapshot {
  const InverterSnapshot({
    this.telemetry,
    this.inverterOnline,
    this.operatingMode,
    this.warnings,
    this.protocol,
    this.firmware,
    this.rawRatings,
    this.ratings = const {},
    this.qpigsOk,
    this.qpigsFail,
    this.lastTelemetryAt,
  });

  final InverterTelemetry? telemetry;
  final bool? inverterOnline;
  final String? operatingMode;
  final String? warnings;
  final String? protocol;
  final String? firmware;
  final String? rawRatings;
  final Map<String, String> ratings;
  final String? qpigsOk;
  final String? qpigsFail;
  final DateTime? lastTelemetryAt;

  InverterSnapshot copyWith({
    InverterTelemetry? telemetry,
    bool? inverterOnline,
    String? operatingMode,
    String? warnings,
    String? protocol,
    String? firmware,
    String? rawRatings,
    Map<String, String>? ratings,
    String? qpigsOk,
    String? qpigsFail,
    DateTime? lastTelemetryAt,
  }) {
    return InverterSnapshot(
      telemetry: telemetry ?? this.telemetry,
      inverterOnline: inverterOnline ?? this.inverterOnline,
      operatingMode: operatingMode ?? this.operatingMode,
      warnings: warnings ?? this.warnings,
      protocol: protocol ?? this.protocol,
      firmware: firmware ?? this.firmware,
      rawRatings: rawRatings ?? this.rawRatings,
      ratings: ratings ?? this.ratings,
      qpigsOk: qpigsOk ?? this.qpigsOk,
      qpigsFail: qpigsFail ?? this.qpigsFail,
      lastTelemetryAt: lastTelemetryAt ?? this.lastTelemetryAt,
    );
  }
}
