import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/inverter_provider.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

class InverterInformationScreen extends ConsumerWidget {
  const InverterInformationScreen({super.key});

  static const Map<String, String> _labels = {
    'grid_rated_voltage': 'Grid rated voltage',
    'grid_rated_current': 'Grid rated current',
    'ac_output_rated_voltage': 'AC output rated voltage',
    'ac_output_rated_frequency': 'AC output rated frequency',
    'ac_output_rated_current': 'AC output rated current',
    'ac_output_rated_apparent_power': 'Rated apparent power',
    'ac_output_rated_active_power': 'Rated active power',
    'battery_nominal_voltage': 'Battery nominal voltage',
    'battery_recharge_voltage': 'Battery recharge voltage',
    'battery_under_voltage': 'Battery under-voltage',
    'battery_bulk_voltage': 'Battery bulk voltage',
    'battery_float_voltage': 'Battery float voltage',
    'battery_type': 'Battery type',
    'max_ac_charging_current': 'Maximum AC charging current',
    'max_charging_current': 'Maximum charging current',
    'input_voltage_range': 'Input voltage range',
    'output_source_priority': 'Output source priority',
    'charger_source_priority': 'Charger source priority',
    'parallel_max_units': 'Maximum parallel units',
    'machine_type': 'Machine type',
    'topology': 'Topology',
    'output_mode': 'Output mode',
    'battery_redischarge_voltage': 'Battery redischarge voltage',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(inverterMqttServiceProvider);
    final snapshot = ref.watch(inverterSnapshotProvider).asData?.value ?? service.snapshot;
    final ratings = snapshot.ratings;

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page, elevation: 0,
        iconTheme: const IconThemeData(color: _darkGreen),
        title: const Text('Inverter Information', style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold)),
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        _section('Device information', Icons.memory, [
          _row('Protocol', snapshot.protocol),
          _row('Firmware version', snapshot.firmware),
        ]),
        const SizedBox(height: 16),
        _section('Inverter ratings and settings', Icons.tune, [
          if (ratings.isEmpty)
            const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Text('No individual rating topics received yet.', style: TextStyle(color: Colors.black54)))
          else
            ..._labels.entries
                .where((entry) => ratings.containsKey(entry.key))
                .map((entry) => _row(entry.value, ratings[entry.key])),
        ]),
        const SizedBox(height: 16),
        _section('Raw QPIRI response', Icons.data_object, [
          Text(
            snapshot.rawRatings?.isNotEmpty == true
                ? snapshot.rawRatings!
                : 'Raw ratings response is not available yet.',
            style: const TextStyle(color: Colors.black87, fontFamily: 'monospace', fontSize: 12, height: 1.5),
          ),
        ]),
        const SizedBox(height: 16),
        _section('Communication statistics', Icons.sync_alt, [
          _row('Successful QPIGS reads', snapshot.qpigsOk),
          _row('Failed QPIGS reads', snapshot.qpigsFail),
        ]),
      ]),
    );
  }

  Widget _section(String title, IconData icon, List<Widget> children) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: Colors.white, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE2EAE0)),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.025), blurRadius: 10, offset: const Offset(0, 3))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Icon(icon, color: _green), const SizedBox(width: 9), Expanded(child: Text(title, style: const TextStyle(color: _darkGreen, fontWeight: FontWeight.bold, fontSize: 16)))]),
      const SizedBox(height: 12),
      ...children,
    ]),
  );

  Widget _row(String label, String? value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 5, child: Text(label, style: const TextStyle(color: Colors.black54, fontSize: 13))),
      const SizedBox(width: 12),
      Expanded(flex: 5, child: Text(value?.isNotEmpty == true ? value! : 'Unavailable', textAlign: TextAlign.end, style: const TextStyle(color: _darkGreen, fontWeight: FontWeight.w600, fontSize: 13))),
    ]),
  );
}
