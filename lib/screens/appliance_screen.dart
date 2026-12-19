
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/appliance.dart';
import '../providers/appliance_provider.dart';

class ApplianceScreen extends ConsumerWidget {
  const ApplianceScreen({super.key});

  void addAppliance(BuildContext context, WidgetRef ref) {
    final name = TextEditingController();
    final watts = TextEditingController();
    final hours = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Appliance'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'Appliance Name')),
            TextField(controller: watts, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Power (Watts)')),
            TextField(controller: hours, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Hours Per Day')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final w = double.tryParse(watts.text);
              final h = double.tryParse(hours.text);

              if (name.text.trim().isEmpty || w == null || h == null ||
                  w <= 0 || h < 0 || h > 24) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter valid details.')),
                );
                return;
              }

              final appliance = Appliance(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: name.text.trim(),
                watts: w,
                hoursPerDay: h,
                isOn: false,
              );

              try {
                await ref.read(applianceProvider.notifier).addAppliance(appliance);
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Save failed: $e')),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ).then((_) {
      name.dispose();
      watts.dispose();
      hours.dispose();
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applianceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F3),
      appBar: AppBar(
        title: const Text('Appliances', style: TextStyle(
          color: Color(0xFF14532D), fontWeight: FontWeight.bold,
        )),
        backgroundColor: const Color(0xFFF5F8F3),
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
        data: (appliances) {
          final totalLoad = appliances
              .where((a) => a.isOn)
              .fold<double>(0, (sum, a) => sum + a.watts);

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text('Manage Your Appliances',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold,
                      color: Color(0xFF14532D))),
              const SizedBox(height: 6),
              const Text('Control your appliances and monitor power usage.',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF238B50), Color(0xFF14532D)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.electrical_services,
                        color: Colors.white, size: 35),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Active Load',
                            style: TextStyle(color: Colors.white70)),
                        Text('${totalLoad.toStringAsFixed(1)} W',
                            style: const TextStyle(
                              color: Colors.white, fontSize: 25,
                              fontWeight: FontWeight.bold,
                            )),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              const Text('Your Appliances',
                  style: TextStyle(fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF14532D))),
              const SizedBox(height: 12),

              if (appliances.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(child: Text('No appliances added yet.')),
                ),

              ...appliances.map((appliance) => Card(
                color: Colors.white,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.electrical_services,
                        color: Color(0xFF238B50)),
                  ),
                  title: Text(appliance.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF14532D),
                      )),
                  subtitle: Text(
                    '${appliance.watts} W  •  ${appliance.hoursPerDay} hours/day',
                  ),
                  activeColor: const Color(0xFF238B50),
                  value: appliance.isOn,
                  onChanged: (_) {
                    ref.read(applianceProvider.notifier)
                        .toggleAppliance(appliance);
                  },
                ),
              )),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF238B50),
        foregroundColor: Colors.white,
        onPressed: () => addAppliance(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
