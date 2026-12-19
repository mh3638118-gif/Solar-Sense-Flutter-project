
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/battery_provider.dart';
import '../providers/appliance_provider.dart';
import '../services/calculation_service.dart';

const Color batteryGreen = Color(0xFF238B50);
const Color batteryDarkGreen = Color(0xFF14532D);
const Color batteryBackground = Color(0xFFF5F8F3);

class BatteryScreen extends ConsumerWidget {
  const BatteryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final battery = ref.watch(batteryProvider);
    final applianceState = ref.watch(applianceProvider);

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
        error: (e, s) => Center(child: Text('Error: $e')),
        data: (appliances) {
          final load = appliances
              .where((a) => a.isOn)
              .fold<double>(0, (sum, a) => sum + a.watts);

          final runtime =
              CalculationService.calculateRuntime(battery, load);

          final percentage =
              (battery.chargePercentage / 100).clamp(0.0, 1.0).toDouble();

          final percentageColor = percentage <= 0.20
              ? Colors.orange
              : batteryGreen;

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
                      'Monitor your battery level and power consumption.',
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 25),

                    Container(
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
                                    backgroundColor:
                                        const Color(0xFFE8F0E8),
                                    valueColor:
                                        AlwaysStoppedAnimation<Color>(
                                      percentageColor,
                                    ),
                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.battery_charging_full,
                                      size: 35,
                                      color: percentageColor,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '${battery.chargePercentage}%',
                                      style: const TextStyle(
                                        fontSize: 37,
                                        fontWeight: FontWeight.bold,
                                        color: batteryDarkGreen,
                                      ),
                                    ),
                                    const Text(
                                      'Battery Level',
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 22),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: percentage <= 0.20
                                  ? Colors.orange.withOpacity(0.12)
                                  : const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              percentage <= 0.20
                                  ? 'Low Battery'
                                  : 'Battery Charge Available',
                              style: TextStyle(
                                color: percentage <= 0.20
                                    ? Colors.orange.shade800
                                    : batteryDarkGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Battery Information',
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
                              'Voltage',
                              '${battery.voltage} V',
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _infoCard(
                              Icons.battery_full,
                              'Capacity',
                              '${battery.capacityAh} Ah',
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _infoCard(
                              Icons.electrical_services,
                              'Active Load',
                              '${load.toStringAsFixed(1)} W',
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _infoCard(
                            Icons.bolt,
                            'Voltage',
                            '${battery.voltage} V',
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            Icons.battery_full,
                            'Capacity',
                            '${battery.capacityAh} Ah',
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            Icons.electrical_services,
                            'Active Load',
                            '${load.toStringAsFixed(1)} W',
                          ),
                        ],
                      ),

                    const SizedBox(height: 25),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            batteryGreen,
                            batteryDarkGreen,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.schedule,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Estimated Battery Runtime',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  load > 0
                                      ? '${runtime.toStringAsFixed(2)} Hours'
                                      : 'No active appliances',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'Based on current active load',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE2EAE0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: batteryGreen, size: 25),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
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
}
