
class Bill {
  final String id;
  final double units;
  final double ratePerUnit;
  final double totalAmount;
  final DateTime date;

  Bill({
    required this.id,
    required this.units,
    required this.ratePerUnit,
    required this.totalAmount,
    required this.date,
  });
}
