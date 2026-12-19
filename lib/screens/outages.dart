
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/outage.dart';
import '../providers/outage_provider.dart';
import '../services/outage_service.dart';

class OutagesScreen extends ConsumerWidget {
  const OutagesScreen({super.key});

  Future<void> add(BuildContext context, WidgetRef ref) async {
    final start = TextEditingController(
      text: DateTime.now().toString().substring(0, 16),
    );
    final end = TextEditingController(
      text: DateTime.now().add(const Duration(hours: 1))
          .toString().substring(0, 16),
    );

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Power Outage'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: start,
              decoration: const InputDecoration(labelText: 'Start Time'),
            ),
            TextField(
              controller: end,
              decoration: const InputDecoration(labelText: 'End Time'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final s = DateTime.tryParse(start.text);
              final e = DateTime.tryParse(end.text);

              if (s == null || e == null || !e.isAfter(s)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter valid outage times.')),
                );
                return;
              }

              await ref.read(outageProvider.notifier).addOutage(
                Outage(
                  id: DateTime.now().microsecondsSinceEpoch.toString(),
                  startTime: s,
                  endTime: e,
                ),
              );

              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    start.dispose();
    end.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(outageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Power Outages')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Outage History',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text('Monitor and manage your power interruptions.'),
            const SizedBox(height: 20),

            Expanded(
              child: state.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stack) => Center(child: Text('Error: $error')),
                data: (list) {
                  if (list.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.power_off, size: 50, color: Colors.green),
                          SizedBox(height: 12),
                          Text('No outage records yet.'),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final outage = list[index];

                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE5F3E9),
                            child: Icon(Icons.power_off, color: Colors.green),
                          ),
                          title: Text(
                            outage.startTime.toLocal()
                                .toString().substring(0, 16),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'Duration: ${OutageService.formatDuration(outage)}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              ref.read(outageProvider.notifier)
                                  .removeOutage(outage.id);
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => add(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
