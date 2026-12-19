class Appliance {
  final String id;
  final String name;
  final double watts;
  final double hoursPerDay;
  final bool isOn;

  Appliance({
    required this.id,
    required this.name,
    required this.watts,
    required this.hoursPerDay,
    required this.isOn,
  });

  Appliance copyWith({
    String? id,
    String? name,
    double? watts,
    double? hoursPerDay,
    bool? isOn,
  }) {
    return Appliance(
      id: id ?? this.id,
      name: name ?? this.name,
      watts: watts ?? this.watts,
      hoursPerDay: hoursPerDay ?? this.hoursPerDay,
      isOn: isOn ?? this.isOn,
    );
  }
}