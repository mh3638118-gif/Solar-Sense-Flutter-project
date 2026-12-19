
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/bill.dart';
import '../providers/bill_provider.dart';
import '../services/bill_service.dart';

class BillsScreen extends ConsumerStatefulWidget {
  const BillsScreen({super.key});

  @override
  ConsumerState<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends ConsumerState<BillsScreen> {
  final units = TextEditingController();
  final rate = TextEditingController();

  @override
  void dispose() {
    units.dispose();
    rate.dispose();
    super.dispose();
  }

  Future<void> add() async {
    final u = double.tryParse(units.text);
    final r = double.tryParse(rate.text);

    if (u == null || r == null || u < 0 || r < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter valid values.')),
      );
      return;
    }

    final bill = Bill(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      units: u,
      ratePerUnit: r,
      totalAmount: BillService.calculateBill(u, r),
      date: DateTime.now(),
    );

    try {
      await ref.read(billProvider.notifier).addBill(bill);
      units.clear();
      rate.clear();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Save failed: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(billProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F3),
      appBar: AppBar(
        title: const Text('Electricity Bills',
            style: TextStyle(
              color: Color(0xFF14532D),
              fontWeight: FontWeight.bold,
            )),
        backgroundColor: const Color(0xFFF5F8F3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Calculate Your Bill',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF14532D),
                )),
            const SizedBox(height: 6),
            const Text('Enter your electricity consumption details.',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 20),

            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    TextField(
                      controller: units,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Units consumed (kWh)',
                        prefixIcon: Icon(Icons.electric_bolt,
                            color: Color(0xFF238B50)),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: rate,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Rate per unit (Rs.)',
                        prefixIcon: Icon(Icons.currency_rupee,
                            color: Color(0xFF238B50)),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: add,
                        icon: const Icon(Icons.calculate),
                        label: const Text('Calculate and Save'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF238B50),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),
            const Text('Bill History',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF14532D),
                )),
            const SizedBox(height: 12),

            Expanded(
              child: state.when(
                loading: () => const Center(
                    child: CircularProgressIndicator()),
                error: (e, s) => Center(child: Text('Error: $e')),
                data: (bills) {
                  if (bills.isEmpty) {
                    return const Center(
                        child: Text('No bills saved yet.'));
                  }

                  return ListView.builder(
                    itemCount: bills.length,
                    itemBuilder: (context, index) {
                      final bill = bills[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE8F5E9),
                            child: Icon(Icons.receipt_long,
                                color: Color(0xFF238B50)),
                          ),
                          title: Text(
                            'Rs. ${bill.totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF14532D),
                            ),
                          ),
                          subtitle: Text(
                            '${bill.units} units × Rs. ${bill.ratePerUnit}\n'
                            '${bill.date.toLocal().toString().substring(0, 10)}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.red),
                            onPressed: () {
                              ref.read(billProvider.notifier)
                                  .removeBill(bill.id);
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
