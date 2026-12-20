import 'dart:async';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/inverter_telemetry.dart';

class DailyEnergyPoint {
  const DailyEnergyPoint({required this.day, required this.energyKwh});
  final DateTime day;
  final double energyKwh;
}

/// Owns local persistence and history queries for inverter measurements.
class InverterLogService {
  InverterLogService(this._database);
  final AppDatabase _database;

  Future<void> saveTelemetry(InverterTelemetry telemetry,
      {String? operatingMode, String? warnings}) async {
    final id =
        '${telemetry.recordedAt.microsecondsSinceEpoch}_${telemetry.rawResponse.hashCode}';
    await _database.into(_database.inverterLogEntries).insert(
      telemetry.toCompanion(
        id: id, operatingMode: operatingMode, warnings: warnings),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<InverterLogEntry?> latest() async {
    final query = _database.select(_database.inverterLogEntries)
      ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)])
      ..limit(1);
    final rows = await query.get();
    return rows.isEmpty ? null : rows.first;
  }

  Stream<InverterLogEntry?> watchLatest() {
    final query = _database.select(_database.inverterLogEntries)
      ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)])
      ..limit(1);
    return query.watch().map((rows) => rows.isEmpty ? null : rows.first);
  }

  Future<List<InverterLogEntry>> history(
      {required DateTime since, int limit = 1200}) async {
    final query = _database.select(_database.inverterLogEntries)
      ..where((row) => row.recordedAt.isBiggerOrEqualValue(since))
      ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)])
      ..limit(limit);
    final rows = await query.get();
    return rows.reversed.toList(growable: false);
  }

  Stream<List<InverterLogEntry>> watchHistory(
      {required DateTime since, int limit = 1200}) {
    final query = _database.select(_database.inverterLogEntries)
      ..where((row) => row.recordedAt.isBiggerOrEqualValue(since))
      ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)])
      ..limit(limit);
    return query.watch().map(
        (rows) => rows.reversed.toList(growable: false));
  }

  Stream<List<InverterChartPoint>> watchChartHistory({
    required DateTime since,
    required Duration period,
    int maxPoints = 900,
  }) {
    final bucketSeconds =
        (period.inSeconds / maxPoints).ceil().clamp(1, 86400).toInt();
    final bucket = 'CAST(recorded_at / $bucketSeconds AS INTEGER)';
    final sql = '''
      SELECT
        ($bucket * $bucketSeconds) AS bucket_time,
        AVG(battery_voltage) AS battery_voltage,
        AVG(pv_charging_power) AS pv_charging_power,
        AVG(output_active_power) AS output_active_power,
        AVG(load_percent) AS load_percent,
        AVG(battery_charge_current) AS battery_charge_current
      FROM inverter_log_entries
      WHERE recorded_at >= ?
      GROUP BY $bucket
      ORDER BY bucket_time ASC
    ''';
    final query = _database.customSelect(
      sql,
      variables: [Variable<DateTime>(since)],
      readsFrom: {_database.inverterLogEntries},
    );
    return query.watch().map((rows) => rows.map((row) {
      final seconds = row.read<int>('bucket_time');
      return InverterChartPoint(
        recordedAt: DateTime.fromMillisecondsSinceEpoch(seconds * 1000),
        batteryVoltage: row.read<double?>('battery_voltage'),
        pvChargingPower: row.read<double?>('pv_charging_power'),
        outputActivePower: row.read<double?>('output_active_power'),
        loadPercent: row.read<double?>('load_percent'),
        batteryChargeCurrent: row.read<double?>('battery_charge_current'),
      );
    }).toList(growable: false));
  }

  /// Integrates raw PV watts between samples, splitting intervals at midnight.
  /// Gaps longer than 15 minutes are ignored to avoid inflated outage estimates.
  Stream<List<DailyEnergyPoint>> watchDailyEnergy({
    required DateTime since,
    Duration maximumGap = const Duration(minutes: 15),
  }) {
    final query = _database.select(_database.inverterLogEntries)
      ..where((row) => row.recordedAt.isBiggerOrEqualValue(since))
      ..orderBy([(row) => OrderingTerm.asc(row.recordedAt)]);

    return query.watch().map((rows) {
      final totals = <DateTime, double>{};
      for (var i = 1; i < rows.length; i++) {
        final a = rows[i - 1];
        final b = rows[i];
        final start = a.recordedAt;
        final end = b.recordedAt;
        final p0 = a.pvChargingPower;
        final p1 = b.pvChargingPower;
        if (p0 == null || p1 == null || !p0.isFinite || !p1.isFinite ||
            p0 < 0 || p1 < 0 || !end.isAfter(start)) continue;
        final duration = end.difference(start);
        if (duration > maximumGap) continue;

        var cursor = start;
        while (cursor.isBefore(end)) {
          final midnight = DateTime(cursor.year, cursor.month, cursor.day + 1);
          final segmentEnd = midnight.isBefore(end) ? midnight : end;
          final startFraction = cursor.difference(start).inMicroseconds /
              duration.inMicroseconds;
          final endFraction = segmentEnd.difference(start).inMicroseconds /
              duration.inMicroseconds;
          final wattsAtStart = p0 + (p1 - p0) * startFraction;
          final wattsAtEnd = p0 + (p1 - p0) * endFraction;
          final seconds = segmentEnd.difference(cursor).inMicroseconds / 1e6;
          final kwh = ((wattsAtStart + wattsAtEnd) / 2) * seconds / 3600000;
          final day = DateTime(cursor.year, cursor.month, cursor.day);
          totals.update(day, (value) => value + kwh, ifAbsent: () => kwh);
          cursor = segmentEnd;
        }
      }
      final points = totals.entries.map((entry) =>
          DailyEnergyPoint(day: entry.key, energyKwh: entry.value)).toList();
      points.sort((a, b) => a.day.compareTo(b.day));
      return points;
    });
  }

  Future<int> count() async {
    final countExpression = _database.inverterLogEntries.id.count();
    final query = _database.selectOnly(_database.inverterLogEntries)
      ..addColumns([countExpression]);
    return await query.map((row) => row.read(countExpression) ?? 0).getSingle();
  }
}
