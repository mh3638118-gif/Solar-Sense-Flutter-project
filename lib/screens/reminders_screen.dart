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

  // Guards against double taps opening two editors or two confirm dialogs.
  bool _editorOpen = false;
  bool _deleteDialogOpen = false;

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

  /// Opens the full-screen editor. A page route (rather than a dialog that
  /// itself opens date/time pickers) keeps a single modal layer on screen and
  /// lets the editor own and dispose its controllers with its own lifecycle.
  Future<void> _openEditor({Reminder? existing}) async {
    if (_editorOpen) return;
    _editorOpen = true;

    // Captured before any await so no BuildContext is used across a gap.
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    Reminder? result;
    try {
      result = await navigator.push<Reminder>(
        MaterialPageRoute<Reminder>(
          fullscreenDialog: true,
          builder: (_) => _ReminderEditorPage(existing: existing),
        ),
      );
    } finally {
      _editorOpen = false;
    }
    if (result == null || !mounted) return;

    final saved = result;
    final notifications = LocalNotificationService.instance;
    final notifier = ref.read(reminderProvider.notifier);

    try {
      if (existing == null) {
        await notifier.addReminder(saved);
      } else {
        await notifier.updateReminder(saved);
      }
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not save reminder: $error')),
      );
      return;
    }

    try {
      if (saved.date.isAfter(DateTime.now())) {
        // Scheduling with the same id replaces any earlier notification, so
        // editing never leaves a duplicate behind.
        await notifications.scheduleReminder(saved);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              existing == null
                  ? 'Reminder saved and notification scheduled.'
                  : 'Reminder updated and notification rescheduled.',
            ),
          ),
        );
      } else {
        await notifications.cancelReminder(saved.id);
        messenger.showSnackBar(
          const SnackBar(content: Text('Reminder updated.')),
        );
      }
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text('Reminder saved, but notification setup failed: $error'),
        ),
      );
    }
  }

  Future<void> _deleteReminder(Reminder reminder) async {
    if (_deleteDialogOpen) return;
    _deleteDialogOpen = true;

    final messenger = ScaffoldMessenger.of(context);

    bool? confirmed;
    try {
      confirmed = await showDialog<bool>(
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
    } finally {
      _deleteDialogOpen = false;
    }
    if (confirmed != true || !mounted) return;

    try {
      await LocalNotificationService.instance.cancelReminder(reminder.id);
    } catch (_) {
      // A missing notification must not block deleting the reminder itself.
    }
    try {
      await ref.read(reminderProvider.notifier).removeReminder(reminder.id);
    } catch (error) {
      messenger.showSnackBar(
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
                key: ValueKey<String>(reminder.id),
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFE2EAE0)),
                ),
                child: ListTile(
                  onTap: () => _openEditor(existing: reminder),
                  contentPadding: const EdgeInsets.only(
                    left: 16,
                    right: 4,
                    top: 10,
                    bottom: 10,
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
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Edit reminder',
                        onPressed: () => _openEditor(existing: reminder),
                        icon: const Icon(Icons.edit_outlined, color: _green),
                      ),
                      IconButton(
                        tooltip: 'Delete reminder',
                        onPressed: () => _deleteReminder(reminder),
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        // Explicit tag so this button can never be paired with another
        // screen's default-tagged FAB in a Hero transition.
        heroTag: 'reminders-add-fab',
        backgroundColor: _green,
        foregroundColor: Colors.white,
        onPressed: () => _openEditor(),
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

/// Full-screen add/edit page. It owns its controllers and disposes them in
/// [State.dispose], which only runs after the route has fully left the tree,
/// so a text field can never outlive its controller.
class _ReminderEditorPage extends StatefulWidget {
  const _ReminderEditorPage({this.existing});

  final Reminder? existing;

  @override
  State<_ReminderEditorPage> createState() => _ReminderEditorPageState();
}

class _ReminderEditorPageState extends State<_ReminderEditorPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController =
      TextEditingController(text: widget.existing?.title ?? '');
  late final TextEditingController _descriptionController =
      TextEditingController(text: widget.existing?.description ?? '');

  late DateTime _selected = widget.existing?.date ?? _defaultDate();
  String? _dateError;
  bool _saving = false;

  bool get _isEditing => widget.existing != null;

  static DateTime _defaultDate() {
    final base = DateTime.now().add(const Duration(minutes: 10));
    return DateTime(base.year, base.month, base.day, base.hour, base.minute);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final current = DateUtils.dateOnly(_selected);
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(today) ? today : current,
      firstDate: today,
      lastDate: today.add(const Duration(days: 3650)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selected = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _selected.hour,
        _selected.minute,
      );
      _dateError = null;
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selected),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selected = DateTime(
        _selected.year,
        _selected.month,
        _selected.day,
        picked.hour,
        picked.minute,
      );
      _dateError = null;
    });
  }

  void _save() {
    if (_saving) return;

    final existing = widget.existing;
    final formValid = _formKey.currentState?.validate() ?? false;
    // An untouched past date on an existing reminder may stay as it is.
    final dateUnchanged = existing != null && _selected == existing.date;
    final dateValid = dateUnchanged || _selected.isAfter(DateTime.now());

    setState(() {
      _dateError = dateValid ? null : 'Choose a future date and time.';
    });
    if (!formValid || !dateValid) return;

    _saving = true;
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).pop(
      Reminder(
        id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        date: _selected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel =
        '${_selected.day.toString().padLeft(2, '0')}/'
        '${_selected.month.toString().padLeft(2, '0')}/'
        '${_selected.year}';
    final timeLabel = TimeOfDay.fromDateTime(_selected).format(context);

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        elevation: 0,
        iconTheme: const IconThemeData(color: _darkGreen),
        title: Text(
          _isEditing ? 'Edit reminder' : 'New reminder',
          style: const TextStyle(
            color: _darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _titleController,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Enter a reminder title.'
                            : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _descriptionController,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2EAE0)),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_month, color: _green),
                    title: const Text('Date'),
                    subtitle: Text(dateLabel),
                    trailing: TextButton(
                      onPressed: _pickDate,
                      child: const Text('Change'),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.access_time, color: _green),
                    title: const Text('Time'),
                    subtitle: Text(timeLabel),
                    trailing: TextButton(
                      onPressed: _pickTime,
                      child: const Text('Change'),
                    ),
                  ),
                ],
              ),
            ),
            if (_dateError != null)
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 4),
                child: Text(
                  _dateError!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12.5,
                  ),
                ),
              ),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: _save,
              child: Text(_isEditing ? 'Save changes' : 'Save reminder'),
            ),
          ],
        ),
      ),
    );
  }
}
