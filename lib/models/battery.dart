
class Battery {
  final double voltage;
  final double capacityAh;
  final double usableDoD;
  final double inverterEfficiency;
  final double chargePercentage;

  Battery({
    required this.voltage,
    required this.capacityAh,
    required this.usableDoD,
    required this.inverterEfficiency,
    required this.chargePercentage,
  });
}

