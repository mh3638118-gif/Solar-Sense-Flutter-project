import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/inverter_snapshot.dart';
import '../models/inverter_telemetry.dart';
import '../providers/inverter_provider.dart';
import 'inverter_history.dart';
import 'inverter_information.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

class InverterMonitoringScreen extends ConsumerWidget {
  const InverterMonitoringScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(inverterConnectionProvider);
    final snapshotAsync = ref.watch(inverterSnapshotProvider);
    final service = ref.watch(inverterMqttServiceProvider);
    final snapshot = snapshotAsync.asData?.value ?? service.snapshot;
    final connectionState = connection.asData?.value ?? service.connectionState;
    final telemetry = snapshot.telemetry;

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        elevation: 0,
        iconTheme: const IconThemeData(color: _darkGreen),
        title: const Text('Inverter Monitoring',
            style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'History',
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const InverterHistoryScreen())),
            icon: const Icon(Icons.show_chart, color: _green),
          ),
          IconButton(
            tooltip: 'Inverter information',
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const InverterInformationScreen())),
            icon: const Icon(Icons.info_outline, color: _green),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: _green,
        onRefresh: () => service.connect(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _connectionCard(connectionState, snapshot),
            const SizedBox(height: 18),
            if (snapshotAsync.hasError)
              _messageCard('Live data error',
                  'Unable to read the latest MQTT state.'),
            if (connectionState == InverterConnectionState.connecting &&
                telemetry == null)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator(color: _green)),
              ),
            if (telemetry == null)
              _messageCard(
                'Waiting for telemetry',
                snapshot.inverterOnline == false
                    ? 'The inverter is offline. Previously recorded history remains available.'
                    : 'No valid inverter/state message has arrived yet. Check the ESP32 and broker connection.',
              )
            else ...[
              _powerFlowCard(telemetry),
              _metricSection('Battery', Icons.battery_charging_full, [
                _Metric('Battery voltage', telemetry.batteryVoltage, 'V'),
                _Metric('Charging current', telemetry.batteryChargeCurrent, 'A'),
                _Metric('Battery capacity', telemetry.batteryCapacity, '%'),
                _Metric('Discharge current', telemetry.batteryDischargeCurrent, 'A'),
                _Metric('SCC voltage', telemetry.batteryVoltageScc, 'V'),
              ]),
              _metricSection('Solar', Icons.wb_sunny_outlined, [
                _Metric('PV input voltage', telemetry.pvInputVoltage, 'V'),
                _Metric('PV input current', telemetry.pvInputCurrent, 'A'),
                _Metric('PV charging power', telemetry.pvChargingPower, 'W'),
              ]),
              _metricSection('AC', Icons.electrical_services, [
                _Metric('Grid voltage', telemetry.gridVoltage, 'V'),
                _Metric('Grid frequency', telemetry.gridFrequency, 'Hz'),
                _Metric('AC output voltage', telemetry.acOutputVoltage, 'V'),
                _Metric('AC output frequency', telemetry.acOutputFrequency, 'Hz'),
                _Metric('Active power', telemetry.outputActivePower, 'W'),
                _Metric('Apparent power', telemetry.outputApparentPower, 'VA'),
              ]),
              _metricSection('Other measurements', Icons.tune, [
                _Metric('Load', telemetry.loadPercent, '%'),
                _Metric('Bus voltage', telemetry.busVoltage, 'V'),
                _Metric('Heatsink temperature', telemetry.heatsinkTemp, '°C'),
              ]),
            ],
            _infoCard('Operating mode',
                snapshot.operatingMode ?? 'Unavailable', Icons.settings_suggest),
            _infoCard('Inverter warnings', _warningText(snapshot.warnings),
                Icons.warning_amber_outlined),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: _green),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const InverterHistoryScreen())),
              icon: const Icon(Icons.show_chart),
              label: const Text('View historical graphs'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _powerFlowCard(InverterTelemetry telemetry) {
    final pv = telemetry.pvChargingPower;
    final load = telemetry.outputActivePower;
    final battery = telemetry.batteryCapacity;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Power Flow',
            style: TextStyle(color: _darkGreen, fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text('Live readings from your inverter',
            style: TextStyle(color: Colors.black54, fontSize: 12)),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: _flowNode(Icons.solar_power, 'Solar panels',
              pv == null ? '—' : '${pv.toStringAsFixed(0)} W',
              const Color(0xFFFFF3CD))),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward, color: _green),
          const SizedBox(width: 8),
          Expanded(child: _flowNode(Icons.electrical_services, 'Inverter',
              'Live system', const Color(0xFFE8F5E9), central: true)),
        ]),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Center(child: Icon(Icons.swap_vert, color: _green, size: 26)),
        ),
        Row(children: [
          Expanded(child: _flowNode(Icons.battery_charging_full, 'Battery',
              battery == null ? '—' : '${battery.toStringAsFixed(0)} %',
              const Color(0xFFE8F5E9))),
          const SizedBox(width: 8),
          Expanded(child: _flowNode(Icons.home_outlined, 'House / Load',
              load == null ? '—' : '${load.toStringAsFixed(0)} W',
              const Color(0xFFE3F2FD))),
          const SizedBox(width: 8),
          Expanded(child: _flowNode(Icons.electric_bolt, 'Grid',
              telemetry.gridVoltage == null
                  ? '—'
                  : '${telemetry.gridVoltage!.toStringAsFixed(0)} V',
              const Color(0xFFF3E5F5))),
        ]),
        const SizedBox(height: 10),
        const Text(
          'Values show measured power, battery charge, and grid voltage. '
          'Arrows are illustrative; import/export direction is not inferred.',
          style: TextStyle(color: Colors.black45, fontSize: 11),
        ),
      ]),
    );
  }

  Widget _flowNode(IconData icon, String label, String value, Color tint,
      {bool central = false}) {
    return Container(
      constraints: const BoxConstraints(minHeight: 100),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 12),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
            color: central ? _green : const Color(0xFFE2EAE0),
            width: central ? 1.6 : 1),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: _darkGreen, size: 25),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                color: _darkGreen)),
        const SizedBox(height: 4),
        Text(value, textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold,
                color: _green)),
      ]),
    );
  }

  Widget _connectionCard(InverterConnectionState state, InverterSnapshot snapshot) {
    final mqttLabel = switch (state) {
      InverterConnectionState.connected => 'MQTT connected',
      InverterConnectionState.connecting => 'Connecting to MQTT',
      InverterConnectionState.error => 'MQTT connection error',
      InverterConnectionState.disconnected => 'MQTT disconnected',
    };
    final onlineLabel = snapshot.inverterOnline == null
        ? 'Inverter status unavailable'
        : snapshot.inverterOnline! ? 'Inverter online' : 'Inverter offline';
    final color = state == InverterConnectionState.connected ? _green : Colors.orange;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_green, _darkGreen]),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.router, color: Colors.white, size: 25),
          const SizedBox(width: 10),
          const Expanded(child: Text('Connection status',
              style: TextStyle(color: Colors.white,
                  fontWeight: FontWeight.bold, fontSize: 17))),
          Icon(Icons.circle, size: 11, color: color),
        ]),
        const SizedBox(height: 13),
        Text(mqttLabel, style: const TextStyle(color: Colors.white,
            fontSize: 15, fontWeight: FontWeight.w600)),
        Text(onlineLabel,
            style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 8),
        Text(
          'Last telemetry: ${snapshot.lastTelemetryAt == null ? 'Never received' : _dateTime(snapshot.lastTelemetryAt!)}',
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ]),
    );
  }

  Widget _metricSection(String title, IconData icon, List<_Metric> metrics) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, color: _green), const SizedBox(width: 9),
          Text(title, style: const TextStyle(color: _darkGreen,
              fontSize: 17, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: metrics.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisExtent: 66,
            crossAxisSpacing: 12, mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            final metric = metrics[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(metric.label, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 4),
                Text(metric.value == null ? '—' :
                    '${metric.value!.toStringAsFixed(1)} ${metric.unit}',
                    style: const TextStyle(color: _darkGreen, fontSize: 17,
                        fontWeight: FontWeight.bold)),
              ],
            );
          },
        ),
      ]),
    );
  }

  Widget _infoCard(String title, String value, IconData icon) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: _cardDecoration(),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: _green), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        Text(title, style: const TextStyle(color: _darkGreen,
            fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(color: Colors.black87)),
      ])),
    ]),
  );

  Widget _messageCard(String title, String message) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(18),
    decoration: _cardDecoration(),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: _darkGreen,
          fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(message, style: const TextStyle(color: Colors.black54)),
    ]),
  );

  String _warningText(String? value) =>
      value == null || value.isEmpty ? 'No warning message received' : value;

  String _dateTime(DateTime value) =>
      '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')} '
      '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}:${value.second.toString().padLeft(2, '0')}';

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: const Color(0xFFE2EAE0)),
    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.025),
        blurRadius: 10, offset: const Offset(0, 3))],
  );
}

class _Metric {
  const _Metric(this.label, this.value, this.unit);
  final String label;
  final double? value;
  final String unit;
}
