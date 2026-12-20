import 'package:flutter_test/flutter_test.dart';
import 'package:solar_sense/models/inverter_flow.dart';
import 'package:solar_sense/models/inverter_telemetry.dart';

InverterTelemetry _t({
  double? gridVoltage,
  double? pvChargingPower,
  double? pvInputCurrent,
  double? batteryChargeCurrent,
  double? batteryDischargeCurrent,
  double? outputActivePower,
  String? statusBits,
}) {
  return InverterTelemetry(
    recordedAt: DateTime(2026, 1, 1),
    rawResponse: '{}',
    gridVoltage: gridVoltage,
    pvChargingPower: pvChargingPower,
    pvInputCurrent: pvInputCurrent,
    batteryChargeCurrent: batteryChargeCurrent,
    batteryDischargeCurrent: batteryDischargeCurrent,
    outputActivePower: outputActivePower,
    statusBits: statusBits,
  );
}

InverterFlowAnalysis _eval(
  InverterTelemetry? t,
  String? mode, {
  bool live = true,
}) =>
    InverterFlowAnalysis.evaluate(telemetry: t, modeText: mode, live: live);

void main() {
  group('grid', () {
    test('voltage alone never proves flow', () {
      expect(_eval(_t(gridVoltage: 230), null).grid.status,
          FlowStatus.unknown);
    });

    test('line mode means grid supplies the load, toward the inverter', () {
      final grid = _eval(_t(gridVoltage: 230), 'L').grid;
      expect(grid.isActive, isTrue);
      expect(grid.direction, FlowDirection.towardInverter);
    });

    test('battery mode with grid present is not grid flow', () {
      expect(_eval(_t(gridVoltage: 230), 'B').grid.status,
          FlowStatus.inactive);
    });

    test('AC charging status bit (b0) marks grid charging', () {
      final grid = _eval(_t(gridVoltage: 230, statusBits: '00000101'), 'B').grid;
      expect(grid.isActive, isTrue);
    });

    test('other status bits do not mark grid flow', () {
      final grid = _eval(_t(gridVoltage: 230, statusBits: '00000100'), 'B').grid;
      expect(grid.isActive, isFalse);
    });

    test('no utility voltage is reported as unavailable', () {
      expect(_eval(_t(gridVoltage: 0), 'B').grid.status, FlowStatus.inactive);
    });
  });

  group('solar', () {
    test('PV power above zero is active toward the inverter', () {
      final solar = _eval(_t(pvChargingPower: 450), null).solar;
      expect(solar.isActive, isTrue);
      expect(solar.direction, FlowDirection.towardInverter);
    });

    test('measured zero is inactive, unmeasured is unknown', () {
      expect(_eval(_t(pvChargingPower: 0, pvInputCurrent: 0), null).solar.status,
          FlowStatus.inactive);
      expect(_eval(_t(gridVoltage: 230), null).solar.status,
          FlowStatus.unknown);
    });
  });

  group('battery', () {
    test('charge current means charging, away from the inverter', () {
      final b = _eval(
        _t(batteryChargeCurrent: 12, batteryDischargeCurrent: 0),
        null,
      ).battery;
      expect(b.direction, FlowDirection.awayFromInverter);
      expect(b.label, 'Charging');
    });

    test('discharge current means discharging, toward the inverter', () {
      final b = _eval(
        _t(batteryChargeCurrent: 0, batteryDischargeCurrent: 20),
        null,
      ).battery;
      expect(b.direction, FlowDirection.towardInverter);
    });

    test('idle needs both currents measured as zero', () {
      expect(
        _eval(_t(batteryChargeCurrent: 0, batteryDischargeCurrent: 0), null)
            .battery
            .status,
        FlowStatus.inactive,
      );
      expect(_eval(_t(batteryChargeCurrent: 0), null).battery.status,
          FlowStatus.unknown);
    });
  });

  group('live gating', () {
    test('stale or offline data never reports active flow', () {
      final a = _eval(
        _t(
          pvChargingPower: 450,
          batteryChargeCurrent: 12,
          outputActivePower: 900,
          gridVoltage: 230,
        ),
        'L',
        live: false,
      );
      expect(a.anyActive, isFalse);
    });
  });

  group('mode parsing', () {
    test('letters and words', () {
      expect(InverterMode.parse('B'), InverterMode.battery);
      expect(InverterMode.parse('Line Mode'), InverterMode.line);
      expect(InverterMode.parse('Power Saving'), InverterMode.powerSaving);
      expect(InverterMode.parse(''), InverterMode.unknown);
    });
  });
}
