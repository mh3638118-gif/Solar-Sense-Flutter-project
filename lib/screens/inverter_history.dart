import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/inverter_telemetry.dart';
import '../providers/inverter_provider.dart';
import '../services/inverter_log_service.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

class InverterHistoryScreen extends ConsumerStatefulWidget {
  const InverterHistoryScreen({super.key});

  @override
  ConsumerState<InverterHistoryScreen> createState() =>
      _InverterHistoryScreenState();
}

class _InverterHistoryScreenState extends ConsumerState<InverterHistoryScreen> {
  InverterHistoryPeriod _period = InverterHistoryPeriod.day;
  int _energyDays = 7;

  @override
  Widget build(BuildContext context) {
    final history = ref.watch(inverterHistoryProvider(_period));
    final dailyEnergy = ref.watch(inverterDailyEnergyProvider(_energyDays));

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        elevation: 0,
        iconTheme: const IconThemeData(color: _darkGreen),
        title: const Text('Inverter History',
            style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Historical performance',
              style: TextStyle(color: _darkGreen, fontSize: 23,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Select a time period to change the range for the measurement graphs.',
            style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 18),
          _periodSelector(),
          const SizedBox(height: 18),
          _dailyEnergyCard(dailyEnergy),
          const SizedBox(height: 16),
          history.when(
            loading: () => const SizedBox(height: 260,
                child: Center(child: CircularProgressIndicator(color: _green))),
            error: (error, stack) => _emptyCard('Could not load local history: $error'),
            data: (rows) {
              if (rows.isEmpty) {
                return _emptyCard(
                    'No inverter readings have been recorded for this period.');
              }
              return Column(children: [
                for (final metric in InverterMetric.values) ...[
                  _metricCard(metric, rows),
                  const SizedBox(height: 14),
                ],
              ]);
            },
          ),
        ],
      ),
    );
  }

  Widget _dailyEnergyCard(AsyncValue<List<DailyEnergyPoint>> energy) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
      decoration: _cardDecoration(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Solar energy generated per day',
            style: TextStyle(color: _darkGreen,
                fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        const Text('Estimated from recorded PV power readings (kWh)',
            style: TextStyle(color: Colors.black54, fontSize: 11)),
        const SizedBox(height: 8),
        Row(children: [
          const Spacer(),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 7, label: Text('7 days')),
              ButtonSegment(value: 30, label: Text('30 days')),
            ],
            selected: {_energyDays},
            onSelectionChanged: (selection) =>
                setState(() => _energyDays = selection.first),
            style: SegmentedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              textStyle: const TextStyle(fontSize: 11),
            ),
          ),
        ]),
        const SizedBox(height: 12),
        energy.when(
          loading: () => const SizedBox(height: 190,
              child: Center(child: CircularProgressIndicator(color: _green))),
          error: (error, stack) => Text('Could not calculate daily energy: $error'),
          data: (rows) {
            if (rows.isEmpty) {
              return const SizedBox(
                height: 150,
                child: Center(child: Text(
                  'Not enough consecutive PV readings yet. '
                  'Daily energy appears as new telemetry is recorded.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54))),
              );
            }
            final maxValue = rows.map((e) => e.energyKwh)
                .reduce((a, b) => a > b ? a : b);
            final maxY = maxValue <= 0 ? 1.0 : maxValue * 1.2;
            return Column(children: [
              SizedBox(
                height: 210,
                child: BarChart(BarChartData(
                  maxY: maxY,
                  gridData: FlGridData(show: true,
                      drawVerticalLine: false,
                      horizontalInterval: maxY / 4),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true, reservedSize: 42,
                        getTitlesWidget: (value, meta) => Text(
                          value.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 9,
                              color: Colors.black54)),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true, reservedSize: 34,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= rows.length) {
                            return const SizedBox.shrink();
                          }
                          final day = rows[index].day;
                          return Padding(
                            padding: const EdgeInsets.only(top: 7),
                            child: Text('${day.day}/${day.month}',
                                style: const TextStyle(fontSize: 9,
                                    color: Colors.black54)),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < rows.length; i++)
                      BarChartGroupData(x: i, barRods: [
                        BarChartRodData(
                          toY: rows[i].energyKwh,
                          color: _green,
                          width: rows.length > 14 ? 7 : 16,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                        ),
                      ]),
                  ],
                )),
              ),
              const SizedBox(height: 8),
              Text(
                'Total shown: ${rows.fold<double>(0, (sum, point) => sum + point.energyKwh).toStringAsFixed(2)} kWh',
                style: const TextStyle(color: _darkGreen,
                    fontWeight: FontWeight.bold),
              ),
            ]);
          },
        ),
      ]),
    );
  }

  Widget _periodSelector() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
    decoration: _cardDecoration(),
    child: DropdownButtonFormField<InverterHistoryPeriod>(
      value: _period,
      decoration: const InputDecoration(
          labelText: 'Time period for measurement graphs',
          border: InputBorder.none),
      isExpanded: true,
      items: InverterHistoryPeriod.values.map((period) =>
          DropdownMenuItem(value: period, child: Text(period.label))).toList(),
      onChanged: (next) {
        if (next != null) setState(() => _period = next);
      },
    ),
  );

  Widget _metricCard(InverterMetric metric, List<InverterChartPoint> rows) {
    final points = rows.where((row) => metric.valueOf(row) != null).map((row) =>
        FlSpot(row.recordedAt.millisecondsSinceEpoch.toDouble(),
            metric.valueOf(row)!)).toList(growable: false);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 18, 14, 14),
      decoration: _cardDecoration(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text('${metric.label} (${metric.unit})',
              style: const TextStyle(color: _darkGreen,
                  fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        const SizedBox(height: 12),
        if (points.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 28),
            child: Center(child: Text(
                'No readings recorded for this measurement.',
                style: TextStyle(color: Colors.black54))),
          )
        else ...[
          SizedBox(height: 220, child: _chart(points, metric)),
          const SizedBox(height: 10),
          _summaryCard(points, metric),
          const SizedBox(height: 5),
          Text('${points.length} plotted readings · newest '
              '${_formatDate(DateTime.fromMillisecondsSinceEpoch(points.last.x.toInt()))}',
              style: const TextStyle(color: Colors.black54, fontSize: 11)),
        ],
      ]),
    );
  }

  Widget _chart(List<FlSpot> points, InverterMetric metric) {
    final minX = points.first.x;
    final lastX = points.last.x;
    final maxX = lastX <= minX ? minX + 1000 : lastX;
    final xInterval = (maxX - minX) / 3;
    final values = points.map((point) => point.y).toList();
    var minY = values.reduce((a, b) => a < b ? a : b);
    var maxY = values.reduce((a, b) => a > b ? a : b);
    if (minY == maxY) {
      final padding = minY.abs() * 0.05;
      final safePadding = padding < 1 ? 1.0 : padding;
      minY -= safePadding;
      maxY += safePadding;
    } else {
      final padding = (maxY - minY) * 0.12;
      minY -= padding;
      maxY += padding;
    }
    final yInterval = (maxY - minY) / 4;
    return LineChart(LineChartData(
      minX: minX, maxX: maxX, minY: minY, maxY: maxY,
      gridData: FlGridData(show: true, drawVerticalLine: false,
          horizontalInterval: yInterval),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(
        topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false)),
        leftTitles: AxisTitles(
          axisNameWidget: Text(metric.unit,
              style: const TextStyle(fontSize: 10, color: Colors.black54)),
          sideTitles: SideTitles(
            showTitles: true, reservedSize: 52, interval: yInterval,
            getTitlesWidget: (value, meta) => SideTitleWidget(
              meta: meta,
              child: SizedBox(width: 45, child: Text(
                _formatAxisNumber(value), textAlign: TextAlign.right,
                maxLines: 1, style: const TextStyle(fontSize: 9,
                    color: Colors.black54))),
            ),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true, reservedSize: 34, interval: xInterval,
            getTitlesWidget: (value, meta) => SideTitleWidget(
              meta: meta,
              child: SizedBox(width: 48, child: Text(
                _formatAxisTime(DateTime.fromMillisecondsSinceEpoch(value.toInt())),
                textAlign: TextAlign.center, maxLines: 1,
                style: const TextStyle(fontSize: 9, color: Colors.black54))),
            ),
          ),
        ),
      ),
      lineTouchData: const LineTouchData(enabled: true),
      lineBarsData: [LineChartBarData(
        spots: points, isCurved: false, color: _green, barWidth: 2.2,
        dotData: FlDotData(show: points.length <= 60),
        belowBarData: BarAreaData(show: true,
            color: _green.withOpacity(0.10)),
      )],
    ));
  }

  Widget _summaryCard(List<FlSpot> points, InverterMetric metric) {
    final values = points.map((point) => point.y).toList();
    final average = values.reduce((a, b) => a + b) / values.length;
    final minimum = values.reduce((a, b) => a < b ? a : b);
    final maximum = values.reduce((a, b) => a > b ? a : b);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      _summaryValue('Min', minimum, metric.unit),
      _summaryValue('Average', average, metric.unit),
      _summaryValue('Max', maximum, metric.unit),
    ]);
  }

  Widget _summaryValue(String label, double value, String unit) => Column(
    children: [
      Text(label, style: const TextStyle(color: Colors.black54, fontSize: 11)),
      const SizedBox(height: 4),
      Text('${value.toStringAsFixed(1)} $unit',
          style: const TextStyle(color: _darkGreen,
              fontWeight: FontWeight.bold, fontSize: 13)),
    ],
  );

  Widget _emptyCard(String message) => Container(
    padding: const EdgeInsets.all(24),
    decoration: _cardDecoration(),
    child: Column(children: [
      const Icon(Icons.insert_chart_outlined, color: _green, size: 42),
      const SizedBox(height: 12),
      Text(message, textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black54)),
    ]),
  );

  String _formatAxisNumber(double value) {
    if (value.abs() >= 100) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }

  String _formatAxisTime(DateTime value) {
    if (_period == InverterHistoryPeriod.week ||
        _period == InverterHistoryPeriod.month) {
      return '${value.day}/${value.month}';
    }
    return '${value.hour.toString().padLeft(2, '0')}:'
        '${value.minute.toString().padLeft(2, '0')}';
  }

  String _formatDate(DateTime value) =>
      '${value.day.toString().padLeft(2, '0')}/'
      '${value.month.toString().padLeft(2, '0')} '
      '${value.hour.toString().padLeft(2, '0')}:'
      '${value.minute.toString().padLeft(2, '0')}';

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: const Color(0xFFE2EAE0)),
    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.025),
        blurRadius: 10, offset: const Offset(0, 3))],
  );
}
