import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_provider.dart';
import '../models/reminder.dart';
import '../services/reminder_service.dart';

class ReminderNotifier extends AsyncNotifier<List<Reminder>> {
  late ReminderService service;

  @override
  Future<List<Reminder>> build() async {
    service = ReminderService(ref.watch(databaseProvider));
    return service.getReminders();
  }

  Future<void> addReminder(Reminder r) async {
    await service.addReminder(r);
    state = AsyncData(await service.getReminders());
  }

  Future<void> updateReminder(Reminder r) async {
    await service.updateReminder(r);
    state = AsyncData(await service.getReminders());
  }

  Future<void> removeReminder(String id) async {
    await service.deleteReminder(id);
    state = AsyncData(await service.getReminders());
  }
}

final reminderProvider =
    AsyncNotifierProvider<ReminderNotifier, List<Reminder>>(
      ReminderNotifier.new,
    );
