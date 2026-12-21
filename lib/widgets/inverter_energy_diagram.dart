import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/inverter_flow.dart';
import '../models/inverter_telemetry.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _solarColor = Color(0xFFF59E0B);
const Color _gridColor = Color(0xFF3B82F6);
const Color _batteryColor = Color(0xFF238B50);
const Color _loadColor = Color(0xFF0EA5E9);
const Color _idleLine = Color(0xFFCBD5CF);
const Color _mutedText = Color(0xFF6B7A6F);

/// Live energy-flow diagram: solar on top, utility left, house right, battery
/// bottom, inverter in the centre. Connection states come from
/// [InverterFlowAnalysis]; nothing is animated unless telemetry confirms it.
class InverterEnergyDiagram extends StatefulWidget {
  const InverterEnergyDiagram({
    super.key,
    required this.telemetry,
    required this.analysis,
    required this.connection,
    required this.inverterOnline,
    required this.modeLabel,
    required this.hasWarning,
    required this.isLive,
    required this.batterySoc,
  });

  final InverterTelemetry? telemetry;
  final InverterFlowAnalysis analysis;
  final InverterConnectionState connection;
  final bool? inverterOnline;
  final String modeLabel;
  final bool hasWarning;

  /// False when values are last-known rather than current.
  final bool isLive;

  /// Calculated SOC from batterySocProvider, or null while it is loading.
  final double? batterySoc;

  @override
  State<InverterEnergyDiagram> createState() => _InverterEnergyDiagramState();
}

class _InverterEnergyDiagramState extends State<InverterEnergyDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _syncAnimation();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant InverterEnergyDiagram oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  /// The ticker only runs while at least one flow is confirmed active.
  void _syncAnimation() {
    final shouldRun = widget.analysis.anyActive && !_reduceMotion;
    if (shouldRun && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!shouldRun && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 360.0;
        final width = math.min(available, 520.0);
        final geometry = _Geometry(width);
        final t = widget.telemetry;
        final a = widget.analysis;

        final links = <_Link>[
          _Link(
            outer: geometry.solar.bottomCenter,
            inner: geometry.inverter.topCenter,
            flow: a.solar,
            color: _solarColor,
          ),
          _Link(
            outer: geometry.battery.topCenter,
            inner: geometry.inverter.bottomCenter,
            flow: a.battery,
            color: _batteryColor,
          ),
          _Link(
            outer: geometry.grid.centerRight,
            inner: geometry.inverter.centerLeft,
            flow: a.grid,
            color: _gridColor,
          ),
          _Link(
            outer: geometry.house.centerLeft,
            inner: geometry.inverter.centerRight,
            flow: a.load,
            color: _loadColor,
          ),
        ];

        return Center(
          child: SizedBox(
            width: width,
            height: geometry.height,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _FlowPainter(
                      links: links,
                      progress: _controller,
                      animate: !_reduceMotion,
                    ),
                  ),
                ),
                Positioned.fromRect(
                  rect: geometry.solar,
                  child: _SolarNode(telemetry: t, flow: a.solar),
                ),
                Positioned.fromRect(
                  rect: geometry.grid,
                  child: _GridNode(telemetry: t, flow: a.grid),
                ),
                Positioned.fromRect(
                  rect: geometry.house,
                  child: _HouseNode(telemetry: t, flow: a.load),
                ),
                Positioned.fromRect(
                  rect: geometry.battery,
                  child: _BatteryNode(
                    telemetry: t,
                    flow: a.battery,
                    soc: widget.batterySoc,
                  ),
                ),
                Positioned.fromRect(
                  rect: geometry.inverter,
                  child: _InverterNode(
                    connection: widget.connection,
                    inverterOnline: widget.inverterOnline,
                    modeLabel: widget.modeLabel,
                    hasWarning: widget.hasWarning,
                    isLive: widget.isLive,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Layout
// ---------------------------------------------------------------------------

class _Geometry {
  _Geometry(double w) {
    final gap = w < 330 ? 12.0 : 18.0;
    final centerW = (w * 0.30).clamp(96.0, 150.0).toDouble();
    final sideW = (w - centerW - gap * 2) / 2;
    final wideW = math.min(w, 270.0);

    const topH = 112.0;
    const midH = 178.0;
    const botH = 128.0;
    const vGap = 38.0;

    solar = Rect.fromLTWH((w - wideW) / 2, 0, wideW, topH);
    inverter = Rect.fromLTWH(sideW + gap, topH + vGap, centerW, midH);
    grid = Rect.fromLTWH(0, inverter.top, sideW, midH);
    house = Rect.fromLTWH(w - sideW, inverter.top, sideW, midH);
    battery = Rect.fromLTWH(
      (w - wideW) / 2,
      inverter.bottom + vGap,
      wideW,
      botH,
    );
    height = battery.bottom;
  }

  late final Rect solar;
  late final Rect inverter;
  late final Rect grid;
  late final Rect house;
  late final Rect battery;
  late final double height;
}

// ---------------------------------------------------------------------------
// Connection painter
// ---------------------------------------------------------------------------

class _Link {
  const _Link({
    required this.outer,
    required this.inner,
    required this.flow,
    required this.color,
  });

  /// Edge of the outer node and edge of the inverter that this line joins.
  final Offset outer;
  final Offset inner;
  final EnergyFlow flow;
  final Color color;
}

class _FlowPainter extends CustomPainter {
  _FlowPainter({
    required this.links,
    required this.progress,
    required this.animate,
  }) : super(repaint: progress);

  final List<_Link> links;
  final Animation<double> progress;
  final bool animate;

  @override
  void paint(Canvas canvas, Size size) {
    for (final link in links) {
      switch (link.flow.status) {
        case FlowStatus.active:
          _paintActive(canvas, link);
        case FlowStatus.inactive:
          _paintInactive(canvas, link);
        case FlowStatus.unknown:
          _paintUnknown(canvas, link);
      }
    }
  }

  void _paintInactive(Canvas canvas, _Link link) {
    final paint = Paint()
      ..color = _idleLine
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(link.outer, link.inner, paint);
  }

  void _paintUnknown(Canvas canvas, _Link link) {
    final paint = Paint()
      ..color = const Color(0xFF9AA79E)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final delta = link.inner - link.outer;
    final length = delta.distance;
    if (length == 0) return;
    final unit = delta / length;
    const dash = 5.0;
    const gap = 5.0;
    var travelled = 0.0;
    while (travelled < length) {
      final end = math.min(travelled + dash, length);
      canvas.drawLine(
        link.outer + unit * travelled,
        link.outer + unit * end,
        paint,
      );
      travelled += dash + gap;
    }

    // "?" badge so an unknown connection can never be mistaken for flow.
    final mid = Offset.lerp(link.outer, link.inner, 0.5)!;
    canvas.drawCircle(mid, 9, Paint()..color = Colors.white);
    canvas.drawCircle(
      mid,
      9,
      Paint()
        ..color = const Color(0xFF9AA79E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    final text = TextPainter(
      text: const TextSpan(
        text: '?',
        style: TextStyle(
          color: Color(0xFF6B7A6F),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(canvas, mid - Offset(text.width / 2, text.height / 2));
  }

  void _paintActive(Canvas canvas, _Link link) {
    final towardInverter =
        link.flow.direction == FlowDirection.towardInverter;
    final start = towardInverter ? link.outer : link.inner;
    final end = towardInverter ? link.inner : link.outer;

    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = link.color.withValues(alpha: 0.28)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    // Moving dots travel from source to destination.
    const dots = 3;
    for (var i = 0; i < dots; i++) {
      final t = animate
          ? (progress.value + i / dots) % 1.0
          : (i + 1) / (dots + 1);
      final position = Offset.lerp(start, end, t)!;
      final fade = math.sin(t * math.pi).clamp(0.0, 1.0).toDouble();
      canvas.drawCircle(
        position,
        4.2,
        Paint()..color = link.color.withValues(alpha: 0.35 + 0.65 * fade),
      );
    }

    // Arrowhead at the destination end shows the direction.
    final direction = end - start;
    final length = direction.distance;
    if (length == 0) return;
    final unit = direction / length;
    final normal = Offset(-unit.dy, unit.dx);
    final tip = end;
    final base = end - unit * 11;
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(base.dx + normal.dx * 6, base.dy + normal.dy * 6)
      ..lineTo(base.dx - normal.dx * 6, base.dy - normal.dy * 6)
      ..close();
    canvas.drawPath(path, Paint()..color = link.color);
  }

  @override
  bool shouldRepaint(covariant _FlowPainter oldDelegate) => true;
}

// ---------------------------------------------------------------------------
// Shared node widgets
// ---------------------------------------------------------------------------

String _fmt(double? value, String unit, {int decimals = 1}) {
  if (value == null) return '—';
  return '${value.toStringAsFixed(decimals)} $unit';
}

/// A white rounded panel. Its content is scaled down rather than overflowing
/// on narrow screens or with large system text.
class _NodeCard extends StatelessWidget {
  const _NodeCard({
    required this.accent,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(9, 9, 9, 8),
  });

  final Color accent;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.10),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
                maxWidth: constraints.maxWidth,
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }
}

class _NodeHeader extends StatelessWidget {
  const _NodeHeader({
    required this.icon,
    required this.title,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.14),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 15, color: accent),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _darkGreen,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.big = false});

  final String label;
  final String value;
  final bool big;

  @override
  Widget build(BuildContext context) {
    // FittedBox keeps long values on one line by shrinking them slightly.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            maxLines: 1,
            style: const TextStyle(color: _mutedText, fontSize: 9.5),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            maxLines: 1,
            style: TextStyle(
              color: _darkGreen,
              fontSize: big ? 17 : 12.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.flow, required this.accent});

  final String label;
  final EnergyFlow flow;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final Color color;
    switch (flow.status) {
      case FlowStatus.active:
        color = accent;
      case FlowStatus.inactive:
        color = const Color(0xFF8A9A8F);
      case FlowStatus.unknown:
        color = const Color(0xFFB7791F);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        maxLines: 2,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Nodes
// ---------------------------------------------------------------------------

class _SolarNode extends StatelessWidget {
  const _SolarNode({required this.telemetry, required this.flow});

  final InverterTelemetry? telemetry;
  final EnergyFlow flow;

  @override
  Widget build(BuildContext context) {
    final t = telemetry;
    return _NodeCard(
      accent: _solarColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: _NodeHeader(
                  icon: Icons.solar_power,
                  title: 'Solar panels',
                  accent: _solarColor,
                ),
              ),
              _Chip(label: flow.label, flow: flow, accent: _solarColor),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _Stat(label: 'PV voltage', value: _fmt(t?.pvInputVoltage, 'V')),
              ),
              Expanded(
                child: _Stat(label: 'PV current', value: _fmt(t?.pvInputCurrent, 'A')),
              ),
              Expanded(
                child: _Stat(
                  label: 'PV power',
                  value: _fmt(t?.pvChargingPower, 'W', decimals: 0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GridNode extends StatelessWidget {
  const _GridNode({required this.telemetry, required this.flow});

  final InverterTelemetry? telemetry;
  final EnergyFlow flow;

  @override
  Widget build(BuildContext context) {
    final t = telemetry;
    return _NodeCard(
      accent: _gridColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _NodeHeader(
            icon: Icons.electrical_services,
            title: 'Utility grid',
            accent: _gridColor,
          ),
          const SizedBox(height: 12),
          _Stat(label: 'Grid voltage', value: _fmt(t?.gridVoltage, 'V'), big: true),
          const SizedBox(height: 8),
          _Stat(label: 'Frequency', value: _fmt(t?.gridFrequency, 'Hz')),
          const SizedBox(height: 10),
          _Chip(label: flow.label, flow: flow, accent: _gridColor),
        ],
      ),
    );
  }
}

class _HouseNode extends StatelessWidget {
  const _HouseNode({required this.telemetry, required this.flow});

  final InverterTelemetry? telemetry;
  final EnergyFlow flow;

  @override
  Widget build(BuildContext context) {
    final t = telemetry;
    final load = t?.loadPercent;
    final fraction = load == null ? 0.0 : (load / 100).clamp(0.0, 1.0).toDouble();
    final Color loadColor = fraction > 0.85
        ? const Color(0xFFDC2626)
        : fraction > 0.6
            ? const Color(0xFFF59E0B)
            : _loadColor;

    return _NodeCard(
      accent: _loadColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _NodeHeader(
            icon: Icons.home_rounded,
            title: 'House load',
            accent: _loadColor,
          ),
          const SizedBox(height: 8),
          _Stat(
            label: 'Active power',
            value: _fmt(t?.outputActivePower, 'W', decimals: 0),
            big: true,
          ),
          const SizedBox(height: 5),
          _Stat(
            label: 'Apparent power',
            value: _fmt(t?.outputApparentPower, 'VA', decimals: 0),
          ),
          const SizedBox(height: 5),
          _Stat(
            label: 'Voltage · Frequency',
            value: t == null || (t.acOutputVoltage == null && t.acOutputFrequency == null)
                ? '—'
                : '${t.acOutputVoltage?.toStringAsFixed(0) ?? '—'} V · '
                    '${t.acOutputFrequency?.toStringAsFixed(1) ?? '—'} Hz',
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: fraction,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE3ECE5),
                    valueColor: AlwaysStoppedAnimation<Color>(loadColor),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                load == null ? '—' : '${load.toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: _darkGreen,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BatteryNode extends StatelessWidget {
  const _BatteryNode({
    required this.telemetry,
    required this.flow,
    required this.soc,
  });

  final InverterTelemetry? telemetry;
  final EnergyFlow flow;
  final double? soc;

  @override
  Widget build(BuildContext context) {
    final t = telemetry;
    return _NodeCard(
      accent: _batteryColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: _NodeHeader(
                  icon: Icons.battery_charging_full,
                  title: 'Battery',
                  accent: _batteryColor,
                ),
              ),
              _Chip(label: flow.label, flow: flow, accent: _batteryColor),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _BatteryGauge(percent: soc),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Stat(label: 'Voltage', value: _fmt(t?.batteryVoltage, 'V')),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: _Stat(
                            label: 'Charging',
                            value: _fmt(t?.batteryChargeCurrent, 'A'),
                          ),
                        ),
                        Expanded(
                          child: _Stat(
                            label: 'Discharging',
                            value: _fmt(t?.batteryDischargeCurrent, 'A'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BatteryGauge extends StatelessWidget {
  const _BatteryGauge({required this.percent});

  final double? percent;

  @override
  Widget build(BuildContext context) {
    final p = percent;
    return SizedBox(
      width: 42,
      height: 70,
      child: CustomPaint(
        painter: _BatteryPainter(p),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              p == null ? '—' : '${p.toStringAsFixed(0)}%',
              style: const TextStyle(
                color: _darkGreen,
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BatteryPainter extends CustomPainter {
  _BatteryPainter(this.percent);

  final double? percent;

  @override
  void paint(Canvas canvas, Size size) {
    const capH = 5.0;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, capH, size.width, size.height - capH),
      const Radius.circular(8),
    );
    final cap = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.3, 0, size.width * 0.4, capH + 2),
      const Radius.circular(2),
    );

    final p = percent;
    final level = p == null ? 0.0 : (p / 100).clamp(0.0, 1.0).toDouble();
    final Color color = p == null
        ? const Color(0xFF9AA79E)
        : p >= 50
            ? _batteryColor
            : p >= 20
                ? const Color(0xFFF59E0B)
                : const Color(0xFFDC2626);

    canvas.drawRRect(cap, Paint()..color = const Color(0xFF9AA79E));
    canvas.drawRRect(body, Paint()..color = const Color(0xFFF1F5F2));

    if (level > 0) {
      canvas.save();
      canvas.clipRRect(body);
      final fillHeight = (size.height - capH) * level;
      canvas.drawRect(
        Rect.fromLTWH(0, size.height - fillHeight, size.width, fillHeight),
        Paint()..color = color.withValues(alpha: 0.5),
      );
      canvas.restore();
    }

    canvas.drawRRect(
      body,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
  }

  @override
  bool shouldRepaint(covariant _BatteryPainter oldDelegate) =>
      oldDelegate.percent != percent;
}

class _InverterNode extends StatelessWidget {
  const _InverterNode({
    required this.connection,
    required this.inverterOnline,
    required this.modeLabel,
    required this.hasWarning,
    required this.isLive,
  });

  final InverterConnectionState connection;
  final bool? inverterOnline;
  final String modeLabel;
  final bool hasWarning;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    final mqttOk = connection == InverterConnectionState.connected;
    final mqttText = switch (connection) {
      InverterConnectionState.connected => 'MQTT',
      InverterConnectionState.connecting => 'Connecting',
      InverterConnectionState.error => 'MQTT error',
      InverterConnectionState.disconnected => 'MQTT off',
    };
    final onlineText = inverterOnline == null
        ? 'Status n/a'
        : inverterOnline!
            ? 'Online'
            : 'Offline';
    final onlineColor = inverterOnline == null
        ? const Color(0xFFFBBF24)
        : inverterOnline!
            ? const Color(0xFF86EFAC)
            : const Color(0xFFFCA5A5);

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2FA760), _darkGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: _green.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
                maxWidth: constraints.maxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.55),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.bolt_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      if (hasWarning)
                        const Positioned(
                          right: -6,
                          top: -6,
                          child: Icon(
                            Icons.warning_rounded,
                            color: Color(0xFFFBBF24),
                            size: 20,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'INVERTER',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      modeLabel,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  _StatusDot(
                    color: onlineColor,
                    label: onlineText,
                  ),
                  const SizedBox(height: 3),
                  _StatusDot(
                    color: mqttOk
                        ? const Color(0xFF86EFAC)
                        : const Color(0xFFFCA5A5),
                    label: mqttText,
                  ),
                  if (!isLive) ...[
                    const SizedBox(height: 5),
                    Text(
                      'Last known',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 9.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          maxLines: 1,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
