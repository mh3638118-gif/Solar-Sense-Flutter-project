import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/appliance.dart';
import '../providers/appliance_provider.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

class ApplianceScreen extends ConsumerWidget {
  const ApplianceScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Appliance appliance,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete appliance?'),
        content: Text('Are you sure you want to delete "${appliance.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref.read(applianceProvider.notifier).removeAppliance(appliance.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${appliance.name} deleted.')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not delete appliance: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applianceProvider);
    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        title: const Text('Appliances',
            style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold)),
        backgroundColor: _page,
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
                      color: _darkGreen)),
              const SizedBox(height: 6),
              const Text('Control your appliances and monitor power usage.',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_green, _darkGreen]),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(children: [
                  const Icon(Icons.electrical_services,
                      color: Colors.white, size: 35),
                  const SizedBox(width: 15),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    const Text('Total Active Load',
                        style: TextStyle(color: Colors.white70)),
                    Text('${totalLoad.toStringAsFixed(1)} W',
                        style: const TextStyle(color: Colors.white,
                            fontSize: 25, fontWeight: FontWeight.bold)),
                  ]),
                ]),
              ),
              const SizedBox(height: 25),
              const Text('Your Appliances',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                      color: _darkGreen)),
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
                    borderRadius: BorderRadius.circular(15)),
                child: Row(children: [
                  Expanded(
                    child: SwitchListTile(
                      secondary: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.electrical_services,
                            color: _green),
                      ),
                      title: Text(appliance.name,
                          style: const TextStyle(fontWeight: FontWeight.bold,
                              color: _darkGreen)),
                      subtitle: Text(
                          '${appliance.watts} W  •  ${appliance.hoursPerDay} hours/day'),
                      activeColor: _green,
                      value: appliance.isOn,
                      onChanged: (_) => ref
                          .read(applianceProvider.notifier)
                          .toggleAppliance(appliance),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete appliance',
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () =>
                        _confirmDelete(context, ref, appliance),
                  ),
                  const SizedBox(width: 6),
                ]),
              )),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _green,
        foregroundColor: Colors.white,
        onPressed: () => showDialog<void>(
          context: context,
          builder: (_) => const _AddApplianceDialog(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _AddApplianceDialog extends ConsumerStatefulWidget {
  const _AddApplianceDialog();

  @override
  ConsumerState<_AddApplianceDialog> createState() =>
      _AddApplianceDialogState();
}

class _AddApplianceDialogState extends ConsumerState<_AddApplianceDialog> {
  final _nameController = TextEditingController();
  final _wattsController = TextEditingController();
  final _hoursController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _wattsController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    final watts = double.tryParse(_wattsController.text);
    final hours = double.tryParse(_hoursController.text);
    if (name.isEmpty || watts == null || hours == null ||
        watts <= 0 || hours < 0 || hours > 24) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter valid details.')));
      return;
    }
    setState(() => _saving = true);
    final appliance = Appliance(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name, watts: watts, hoursPerDay: hours, isOn: false,
    );
    try {
      await ref.read(applianceProvider.notifier).addAppliance(appliance);
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $error')));
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Add Appliance'),
    content: SingleChildScrollView(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: _nameController,
            decoration: const InputDecoration(labelText: 'Appliance Name')),
        TextField(controller: _wattsController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Power (Watts)')),
        TextField(controller: _hoursController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Hours Per Day')),
      ]),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.of(context).pop(),
        child: const Text('Cancel')),
      ElevatedButton(
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox(width: 18, height: 18,
                child: CircularProgressIndicator(strokeWidth: 2))
            : const Text('Save')),
    ],
  );
}
