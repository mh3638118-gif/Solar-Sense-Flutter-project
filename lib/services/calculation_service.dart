
import '../models/battery.dart';

class CalculationService {

  static double calculateRuntime(
      Battery battery,
      double loadWatts,
      ) {
    if (loadWatts <= 0) {
      return 0;
    }

    double usableEnergy =
        battery.voltage *
            battery.capacityAh *
            battery.usableDoD *
            battery.inverterEfficiency;

    return usableEnergy / loadWatts;
  }

}
