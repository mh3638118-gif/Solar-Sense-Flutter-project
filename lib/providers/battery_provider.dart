
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/battery.dart';

class BatteryNotifier extends Notifier<Battery> {

  @override
  Battery build() {
    return Battery(
      voltage: 24,
      capacityAh: 100,
      usableDoD: 0.8,
      inverterEfficiency: 0.9,
      chargePercentage: 80,
    );
  }

  void updateBattery(Battery battery) {
    state = battery;
  }
}

final batteryProvider =
NotifierProvider<BatteryNotifier, Battery>(
  BatteryNotifier.new,
);
