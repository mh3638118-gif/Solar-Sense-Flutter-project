import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/inverter_flow.dart';
import '../models/inverter_telemetry.dart';
import '../providers/battery_soc_provider.dart';
import '../providers/inverter_provider.dart';
import '../widgets/inverter_energy_diagram.dart';
import 'inverter_history.dart';
import 'inverter_information.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

/// The ESP32 publishes roughly every 3 s. Older data is shown as last known
/// and no energy flow is animated for it.
const Duration _staleAfter = Duration(seconds: 15);

class InverterMonitoringScreen extends ConsumerStatefulWidget {
  const InverterMonitoringScreen({super.key});

  @override
  ConsumerState<InverterMonitoringScreen> createState() =>
      _InverterMonitoringScreenState();
}

class _InverterMonitoringScreenState
    extends ConsumerState<InverterMonitoringScreen> {
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    // Re-evaluates data age so stale telemetry is noticed even when no new
    // MQTT message arrives to trigger a rebuild.
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const InverterHistoryScreen()),
    );
  }

  void _openInformation() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const InverterInformationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final connectionAsync = ref.watch(inverterConnectionProvider);
    final snapshotAsync = ref.watch(inverterSnapshotProvider);
    final service = ref.watch(inverterMqttServiceProvider);
    final snapshot = snapshotAsync.asData?.value ?? service.snapshot;
    final connection = connectionAsync.asData?.value ?? service.connectionState;
    final telemetry = snapshot.telemetry;
    final batterySoc = ref.watch(batterySocProvider).asData?.value;

    final lastAt = snapshot.lastTelemetryAt;
    final age = lastAt == null ? null : DateTime.now().difference(lastAt);
    final fresh = age != null && age <= _staleAfter;
    final live = telemetry != null &&
        fresh &&
        connection == InverterConnectionState.connected &&
        snapshot.inverterOnline != false;

    final analysis = InverterFlowAnalysis.evaluate(
      telemetry: telemetry,
      modeText: snapshot.operatingMode,
      live: live,
    );

    final rawMode = snapshot.operatingMode?.trim() ?? '';
    final modeLabel = analysis.mode != InverterMode.unknown
        ? analysis.mode.label
        : (rawMode.isEmpty ? 'Mode unknown' : rawMode);
    final hasWarning = _hasWarning(snapshot.warnings);

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        elevation: 0,
        iconTheme: const IconThemeData(color: _darkGreen),
        title: const Text(
          'Inverter Monitoring',
          style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'History',
            onPressed: _openHistory,
            icon: const Icon(Icons.show_chart, color: _green),
          ),
          IconButton(
            tooltip: 'Inverter information',
            onPressed: _openInformation,
            icon: const Icon(Icons.info_outline, color: _green),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: _green,
        onRefresh: () => service.connect(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _StatusStrip(
              connection: connection,
              inverterOnline: snapshot.inverterOnline,
              lastTelemetryAt: lastAt,
              age: age,
              live: live,
              hasTelemetry: telemetry != null,
            ),
            const SizedBox(height: 14),
            if (snapshotAsync.hasError)
              const _MessageCard(
                title: 'Live data error',
                message: 'Unable to read the latest MQTT state.',
              ),
            if (telemetry == null)
              _MessageCard(
                title: 'Waiting for telemetry',
                message: snapshot.inverterOnline == false
                    ? 'The inverter is offline. Previously recorded history remains available.'
                    : 'No valid inverter/state message has arrived yet. Check the ESP32 and broker connection.',
                busy: connection == InverterConnectionState.connecting,
              ),
            _DiagramCard(
              child: InverterEnergyDiagram(
                telemetry: telemetry,
                analysis: analysis,
                connection: connection,
                inverterOnline: snapshot.inverterOnline,
                modeLabel: modeLabel,
                hasWarning: hasWarning,
                isLive: live,
                batterySoc: batterySoc,
              ),
            ),
            const SizedBox(height: 14),
            _WarningCard(text: snapshot.warnings, hasWarning: hasWarning),
            if (telemetry != null) ...[
              const SizedBox(height: 14),
              _OtherMeasurements(telemetry: telemetry),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _openHistory,
                    icon: const Icon(Icons.show_chart),
                    label: const Text('Historical graphs'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _green,
                      side: const BorderSide(color: _green),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _openInformation,
                    icon: const Icon(Icons.info_outline),
                    label: const Text('Information'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// QPIWS-style strings of only zeros, or "none"/"ok" wording, mean no
  /// warning. Anything else is surfaced to the user.
  static bool _hasWarning(String? value) {
    final text = value?.trim().toLowerCase() ?? '';
    if (text.isEmpty) return false;
    if (const {'none', 'ok', 'no warning', 'no warnings', 'normal'}
        .contains(text)) {
      return false;
    }
    return !RegExp(r'^[0\s,]+$').hasMatch(text);
  }
}

// ---------------------------------------------------------------------------
// Pieces
// ---------------------------------------------------------------------------

BoxDecoration _cardDecoration() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFE2EAE0)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.03),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );

String _two(int value) => value.toString().padLeft(2, '0');

String _clockTime(DateTime value) =>
    '${_two(value.hour)}:${_two(value.minute)}:${_two(value.second)}';

String _ago(Duration age) {
  if (age.inSeconds < 5) return 'just now';
  if (age.inSeconds < 60) return '${age.inSeconds} s ago';
  if (age.inMinutes < 60) return '${age.inMinutes} min ago';
  if (age.inHours < 24) return '${age.inHours} h ago';
  return '${age.inDays} d ago';
}

class _StatusStrip extends StatelessWidget {
  const _StatusStrip({
    required this.connection,
    required this.inverterOnline,
    required this.lastTelemetryAt,
    required this.age,
    required this.live,
    required this.hasTelemetry,
  });

  final InverterConnectionState connection;
  final bool? inverterOnline;
  final DateTime? lastTelemetryAt;
  final Duration? age;
  final bool live;
  final bool hasTelemetry;

  @override
  Widget build(BuildContext context) {
    final mqttLabel = switch (connection) {
      InverterConnectionState.connected => 'MQTT connected',
      InverterConnectionState.connecting => 'Connecting to MQTT',
      InverterConnectionState.error => 'MQTT connection error',
      InverterConnectionState.disconnected => 'MQTT disconnected',
    };
    final mqttColor = switch (connection) {
      InverterConnectionState.connected => _green,
      InverterConnectionState.connecting => Colors.orange,
      InverterConnectionState.error => Colors.red,
      InverterConnectionState.disconnected => Colors.orange,
    };
    final onlineLabel = inverterOnline == null
        ? 'Inverter status unavailable'
        : inverterOnline!
            ? 'Inverter online'
            : 'Inverter offline';
    final onlineColor = inverterOnline == null
        ? Colors.orange
        : inverterOnline!
            ? _green
            : Colors.red;

    final lastLabel = lastTelemetryAt == null
        ? 'Last telemetry: never received'
        : 'Last telemetry: ${_clockTime(lastTelemetryAt!)}'
            '${age == null ? '' : ' (${_ago(age!)})'}';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 18,
            runSpacing: 6,
            children: [
              _StatusItem(color: mqttColor, label: mqttLabel),
              _StatusItem(color: onlineColor, label: onlineLabel),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            lastLabel,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
          if (hasTelemetry && !live) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4DB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.history_toggle_off,
                      size: 16, color: Color(0xFFB7791F)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Live data unavailable. Showing the last known values; '
                      'energy flow is not shown.',
                      style: TextStyle(color: Color(0xFF8A5A12), fontSize: 11.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  const _StatusItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 10, color: color),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            color: _darkGreen,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _DiagramCard extends StatelessWidget {
  const _DiagramCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              'Energy flow',
              style: TextStyle(
                color: _darkGreen,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          child,
          const SizedBox(height: 12),
          const _Legend(),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: Colors.black54, fontSize: 11);
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Wrap(
        spacing: 16,
        runSpacing: 6,
        children: [
          _LegendItem(
            icon: Icons.arrow_forward_rounded,
            color: _green,
            label: 'Flow confirmed',
            style: style,
          ),
          _LegendItem(
            icon: Icons.horizontal_rule_rounded,
            color: Color(0xFFB7C2BA),
            label: 'No flow',
            style: style,
          ),
          _LegendItem(
            icon: Icons.help_outline_rounded,
            color: Color(0xFF9AA79E),
            label: 'Not confirmed',
            style: style,
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.style,
  });

  final IconData icon;
  final Color color;
  final String label;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(label, style: style),
      ],
    );
  }
}

class _WarningCard extends StatelessWidget {
  const _WarningCard({required this.text, required this.hasWarning});

  final String? text;
  final bool hasWarning;

  @override
  Widget build(BuildContext context) {
    final message = text == null || text!.trim().isEmpty
        ? 'No warning message received'
        : text!.trim();
    final accent = hasWarning ? const Color(0xFFB7791F) : _green;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration().copyWith(
        color: hasWarning ? const Color(0xFFFFF8E6) : Colors.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            hasWarning
                ? Icons.warning_amber_rounded
                : Icons.check_circle_outline,
            color: accent,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Inverter warnings',
                  style: TextStyle(
                    color: _darkGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(message, style: const TextStyle(color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OtherMeasurements extends StatelessWidget {
  const _OtherMeasurements({required this.telemetry});

  final InverterTelemetry telemetry;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, double?, String)>[
      ('Bus voltage', telemetry.busVoltage, 'V'),
      ('Heatsink temperature', telemetry.heatsinkTemp, '°C'),
      ('Battery voltage (SCC)', telemetry.batteryVoltageScc, 'V'),
    ];
    return Container(
      decoration: _cardDecoration(),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          leading: const Icon(Icons.tune, color: _green),
          title: const Text(
            'Other measurements',
            style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          children: [
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        row.$1,
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ),
                    Text(
                      row.$2 == null
                          ? '—'
                          : '${row.$2!.toStringAsFixed(1)} ${row.$3}',
                      style: const TextStyle(
                        color: _darkGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({
    required this.title,
    required this.message,
    this.busy = false,
  });

  final String title;
  final String message;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (busy)
            const Padding(
              padding: EdgeInsets.only(right: 12, top: 2),
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: _green,
                ),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _darkGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(message, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
