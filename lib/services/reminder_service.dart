import 'sync_deletion_queue.dart';
import '../database/app_database.dart';
import '../models/reminder.dart';

class ReminderService {
  final AppDatabase database;

  ReminderService(this.database);

  static String formatDate(Reminder r) =>
      '${r.date.day}/${r.date.month}/${r.date.year}';

  static String formatTime(Reminder r) =>
      '${r.date.hour.toString().padLeft(2, '0')}:${r.date.minute.toString().padLeft(2, '0')}';

  Future<List<Reminder>> getReminders() async {
    final rows = await database.select(database.reminderEntries).get();
    return rows
        .map(
          (r) => Reminder(
            id: r.id,
            title: r.title,
            description: r.description,
            date: r.date,
          ),
        )
        .toList();
  }

  Future<void> addReminder(Reminder r) async => database
      .into(database.reminderEntries)
      .insert(
        ReminderEntriesCompanion.insert(
          id: r.id,
          title: r.title,
          description: r.description,
          date: r.date,
        ),
      );

  /// Updates a reminder in place, keeping its id so sync and the scheduled
  /// notification (derived from the id) stay attached to the same record.
  Future<void> updateReminder(Reminder r) async => database
      .into(database.reminderEntries)
      .insertOnConflictUpdate(
        ReminderEntriesCompanion.insert(
          id: r.id,
          title: r.title,
          description: r.description,
          date: r.date,
        ),
      );

  Future<void> deleteReminder(String id) async {
    await (database.delete(
      database.reminderEntries,
    )..where((t) => t.id.equals(id))).go();
    await SyncDeletionQueue.add('reminders', id);
  }
}
