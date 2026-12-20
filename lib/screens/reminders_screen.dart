import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/reminder.dart';
import '../providers/reminder_provider.dart';
import '../services/local_notification_service.dart';

const Color _green = Color(0xFF238B50);
const Color _darkGreen = Color(0xFF14532D);
const Color _page = Color(0xFFF5F8F3);

class RemindersScreen extends ConsumerStatefulWidget {
  const RemindersScreen({super.key});

  @override
  ConsumerState<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends ConsumerState<RemindersScreen> {
  bool _syncingNotifications = false;

  @override
  void initState() {
    super.initState();
    _syncExistingReminders();
  }

  Future<void> _syncExistingReminders() async {
    if (_syncingNotifications) return;
    _syncingNotifications = true;
    try {
      final reminders = await ref.read(reminderProvider.future);
      final notificationService = LocalNotificationService.instance;
      for (final reminder in reminders) {
        if (reminder.date.isAfter(DateTime.now()) &&
            !await notificationService.hasPendingReminder(reminder.id)) {
          await notificationService.scheduleReminder(
            reminder,
            requestPermission: false,
          );
        }
      }
    } catch (_) {
      // Keep the reminder list usable when notification permission is off.
    } finally {
      _syncingNotifications = false;
    }
  }

  Future<void> _addReminder() async {
    final reminder = await showDialog<Reminder>(
      context: context,
      builder: (_) => const _AddReminderDialog(),
    );
    if (reminder == null || !mounted) return;

    try {
      await ref.read(reminderProvider.notifier).addReminder(reminder);
      await LocalNotificationService.instance.scheduleReminder(reminder);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reminder saved and notification scheduled.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reminder saved, but notification setup failed: $error')),
      );
    }
  }

  Future<void> _deleteReminder(Reminder reminder) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete reminder?'),
        content: Text('Delete "${reminder.title}" and cancel its notification?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await LocalNotificationService.instance.cancelReminder(reminder.id);
      await ref.read(reminderProvider.notifier).removeReminder(reminder.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not delete reminder: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final remindersAsync = ref.watch(reminderProvider);

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        elevation: 0,
        title: const Text(
          'Reminders',
          style: TextStyle(color: _darkGreen, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: _darkGreen),
      ),
      body: remindersAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: _green),
        ),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Could not load reminders: $error'),
          ),
        ),
        data: (reminders) {
          final sorted = [...reminders]
            ..sort((a, b) => a.date.compareTo(b.date));

          if (sorted.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.notifications_none, size: 54, color: _green),
                    SizedBox(height: 12),
                    Text(
                      'No reminders yet',
                      style: TextStyle(
                        color: _darkGreen,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Add a reminder and Solar Sense will notify you at the selected time.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            itemCount: sorted.length,
            itemBuilder: (context, index) {
              final reminder = sorted[index];
              final isPast = !reminder.date.isAfter(DateTime.now());

              return Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFE2EAE0)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFE7F3EA),
                    child: Icon(
                      isPast
                          ? Icons.notifications_off_outlined
                          : Icons.notifications_active_outlined,
                      color: _green,
                    ),
                  ),
                  title: Text(
                    reminder.title,
                    style: const TextStyle(
                      color: _darkGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (reminder.description.trim().isNotEmpty)
                          Text(reminder.description),
                        const SizedBox(height: 5),
                        Text(
                          '${_formatDate(reminder.date)}  •  ${_formatTime(reminder.date)}'
                          '${isPast ? '  •  Past' : ''}',
                          style: TextStyle(
                            color: isPast ? Colors.black45 : _green,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Delete reminder',
                    onPressed: () => _deleteReminder(reminder),
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _green,
        foregroundColor: Colors.white,
        onPressed: _addReminder,
        icon: const Icon(Icons.add_alarm),
        label: const Text('Add reminder'),
      ),
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year}';

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${date.hour >= 12 ? 'PM' : 'AM'}';
  }
}

class _AddReminderDialog extends ConsumerStatefulWidget {
  const _AddReminderDialog();

  @override
  ConsumerState<_AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends ConsumerState<_AddReminderDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(minutes: 10));
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(primary: _green),
        ),
        child: child!,
      ),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selectedDate = DateTime(
        picked.year, picked.month, picked.day,
        _selectedDate.hour, _selectedDate.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDate),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(primary: _green),
        ),
        child: child!,
      ),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selectedDate = DateTime(
        _selectedDate.year, _selectedDate.month, _selectedDate.day,
        picked.hour, picked.minute,
      );
    });
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a reminder title.')),
      );
      return;
    }
    if (!_selectedDate.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose a future date and time.')),
      );
      return;
    }

    setState(() => _saving = true);
    final reminder = Reminder(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: _descriptionController.text.trim(),
      date: _selectedDate,
    );

    // Unfocus before closing so EditableText finishes focus updates safely.
    FocusScope.of(context).unfocus();
    await Future<void>.delayed(const Duration(milliseconds: 80));
    if (!mounted) return;
    Navigator.of(context).pop(reminder);
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel =
        '${_selectedDate.day.toString().padLeft(2, '0')}/'
        '${_selectedDate.month.toString().padLeft(2, '0')}/'
        '${_selectedDate.year}';
    final timeLabel = TimeOfDay.fromDateTime(_selectedDate).format(context);

    return AlertDialog(
      title: const Text('New reminder'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                autofocus: false,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descriptionController,
                autofocus: false,
                textCapitalization: TextCapitalization.sentences,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_month, color: _green),
                title: const Text('Date'),
                subtitle: Text(dateLabel),
                trailing: TextButton(
                  onPressed: _saving ? null : _pickDate,
                  child: const Text('Change'),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.access_time, color: _green),
                title: const Text('Time'),
                subtitle: Text(timeLabel),
                trailing: TextButton(
                  onPressed: _saving ? null : _pickTime,
                  child: const Text('Change'),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving
              ? null
              : () {
                  FocusScope.of(context).unfocus();
                  Navigator.of(context).pop();
                },
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: _green),
          onPressed: _saving ? null : _save,
          child: _saving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Save reminder'),
        ),
      ],
    );
  }
}
