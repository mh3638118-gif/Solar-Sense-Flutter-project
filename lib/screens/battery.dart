import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/appliance_provider.dart';
import '../providers/battery_soc_provider.dart';
import '../providers/inverter_provider.dart';

const Color batteryGreen = Color(0xFF238B50);
const Color batteryDarkGreen = Color(0xFF14532D);
const Color batteryBackground = Color(0xFFF5F8F3);

class BatteryScreen extends ConsumerWidget {
  const BatteryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final applianceState = ref.watch(applianceProvider);
    final socAsync = ref.watch(batterySocProvider);
    final snapshotAsync = ref.watch(inverterSnapshotProvider);
    final snapshot = snapshotAsync.asData?.value ??
        ref.watch(inverterMqttServiceProvider).snapshot;
    final telemetry = snapshot.telemetry;

    return Scaffold(
      backgroundColor: batteryBackground,
      appBar: AppBar(
        backgroundColor: batteryBackground,
        elevation: 0,
        title: const Text(
          'Battery Management',
          style: TextStyle(
            color: batteryDarkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: batteryDarkGreen),
      ),
      body: applianceState.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: batteryGreen),
        ),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (appliances) {
          final load = appliances
              .where((appliance) => appliance.isOn)
              .fold<double>(0, (sum, appliance) => sum + appliance.watts);

          final charge = socAsync.asData?.value;
          final percentage = charge == null
              ? null
              : (charge / 100).clamp(0.0, 1.0).toDouble();
          final lowBattery = charge != null && charge <= 20;
          final charging = (telemetry?.batteryChargeCurrent ?? 0) > 0.1;
          final discharging =
              (telemetry?.batteryDischargeCurrent ?? 0) > 0.1;
          final flowLabel = charging
              ? 'Battery charging'
              : discharging
                  ? 'Battery discharging'
                  : telemetry == null
                      ? 'Waiting for inverter data'
                      : 'No significant battery current';

          final statusColor = lowBattery ? Colors.orange : batteryGreen;

          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 750;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Battery Overview',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: batteryDarkGreen,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Live readings received directly from your inverter.',
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 25),
                    _chargeCard(
                      charge: charge,
                      percentage: percentage,
                      lowBattery: lowBattery,
                      statusColor: statusColor,
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Live Battery Information',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: batteryDarkGreen,
                      ),
                    ),
                    const SizedBox(height: 15),
                    if (isWide)
                      Row(
                        children: [
                          Expanded(
                            child: _infoCard(
                              Icons.bolt,
                              'Battery voltage',
                              _reading(telemetry?.batteryVoltage, 'V'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _infoCard(
                              Icons.south,
                              'Charging current',
                              _reading(telemetry?.batteryChargeCurrent, 'A'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _infoCard(
                              Icons.north,
                              'Discharge current',
                              _reading(telemetry?.batteryDischargeCurrent, 'A'),
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _infoCard(
                            Icons.bolt,
                            'Battery voltage',
                            _reading(telemetry?.batteryVoltage, 'V'),
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            Icons.south,
                            'Charging current',
                            _reading(telemetry?.batteryChargeCurrent, 'A'),
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            Icons.north,
                            'Discharge current',
                            _reading(telemetry?.batteryDischargeCurrent, 'A'),
                          ),
                        ],
                      ),
                    const SizedBox(height: 12),
                    if (isWide)
                      Row(
                        children: [
                          Expanded(
                            child: _infoCard(
                              Icons.solar_power,
                              'Solar controller voltage',
                              _reading(telemetry?.batteryVoltageScc, 'V'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _infoCard(
                              Icons.electrical_services,
                              'Active appliance load',
                              '${load.toStringAsFixed(1)} W',
                            ),
                          ),
                        ],
                      )
                    else ...[
                      _infoCard(
                        Icons.solar_power,
                        'Solar controller voltage',
                        _reading(telemetry?.batteryVoltageScc, 'V'),
                      ),
                      const SizedBox(height: 12),
                      _infoCard(
                        Icons.electrical_services,
                        'Active appliance load',
                        '${load.toStringAsFixed(1)} W',
                      ),
                    ],
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [batteryGreen, batteryDarkGreen],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.battery_charging_full,
                            color: Colors.white,
                            size: 34,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Battery activity',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  flowLabel,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (telemetry == null) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'No inverter battery readings have arrived yet. '
                        'Check that the inverter is online and publishing '
                        'the inverter/state MQTT topic.',
                        style: TextStyle(color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _chargeCard({
    required double? charge,
    required double? percentage,
    required bool lowBattery,
    required Color statusColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'CURRENT BATTERY CHARGE',
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 1.2,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            width: 190,
            height: 190,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: CircularProgressIndicator(
                    value: percentage,
                    strokeWidth: 14,
                    backgroundColor: const Color(0xFFE8F0E8),
                    valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.battery_charging_full,
                      size: 35,
                      color: statusColor,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      charge == null ? '—' : '${charge.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 37,
                        fontWeight: FontWeight.bold,
                        color: batteryDarkGreen,
                      ),
                    ),
                    const Text(
                      'Battery Level',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: charge == null
                  ? const Color(0xFFF1F3F1)
                  : lowBattery
                      ? Colors.orange.withOpacity(0.12)
                      : const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              charge == null
                  ? 'Waiting for inverter data'
                  : lowBattery
                      ? 'Low Battery'
                      : 'Battery Charge Available',
              style: TextStyle(
                color: charge == null
                    ? Colors.black54
                    : lowBattery
                        ? Colors.orange.shade800
                        : batteryDarkGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2EAE0)),
      ),
      child: Row(
        children: [
          Icon(icon, color: batteryGreen),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: batteryDarkGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _reading(double? value, String unit) =>
      value == null ? '—' : '${value.toStringAsFixed(1)} $unit';
}
