import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../models/reminder.dart';

class LocalNotificationService {
  LocalNotificationService._();

  static final LocalNotificationService instance =
      LocalNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void>? _initialization;

  static const AndroidNotificationDetails _androidDetails =
      AndroidNotificationDetails(
    'solar_sense_reminders',
    'Reminders',
    channelDescription: 'Scheduled reminders from Solar Sense',
    importance: Importance.max,
    priority: Priority.high,
    category: AndroidNotificationCategory.reminder,
    icon: 'ic_notification',
    playSound: true,
    enableVibration: true,
  );

  /// Concurrent callers (the reminders screen and a save in progress) share one
  /// initialisation instead of initialising the plugin twice.
  Future<void> initialize() {
    final pending = _initialization ??= _initializeOnce();
    // Allow a retry later if initialisation failed.
    return pending.catchError((Object error) {
      _initialization = null;
      throw error;
    });
  }

  Future<void> _initializeOnce() async {
    tz_data.initializeTimeZones();
    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('ic_notification'),
    );

    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    // The app opens normally when a reminder notification is tapped.
  }

  int _notificationId(String value) {
    // Stable 31-bit FNV-1a hash; unlike String.hashCode this survives restarts.
    var hash = 0x811c9dc5;
    for (final unit in value.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }

  Future<bool> requestPermissions() async {
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    final notificationsGranted =
        await android?.requestNotificationsPermission() ?? true;
    if (!notificationsGranted) return false;

    return await android?.requestExactAlarmsPermission() ?? false;
  }

  Future<void> scheduleReminder(
    Reminder reminder, {
    bool requestPermission = true,
  }) async {
    await initialize();

    if (!reminder.date.isAfter(DateTime.now())) {
      throw ArgumentError('Choose a reminder time in the future.');
    }

    var exactAllowed = false;
    if (requestPermission) {
      exactAllowed = await requestPermissions();
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android == null) {
        throw StateError('Android notifications are not available.');
      }
    }

    await _plugin.zonedSchedule(
      id: _notificationId(reminder.id),
      title: reminder.title,
      body: reminder.description.trim().isEmpty
          ? 'You have a Solar Sense reminder.'
          : reminder.description.trim(),
      scheduledDate: tz.TZDateTime.from(reminder.date, tz.local),
      notificationDetails: const NotificationDetails(
        android: _androidDetails,
      ),
      androidScheduleMode: exactAllowed
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      payload: reminder.id,
    );
  }

  Future<void> cancelReminder(String reminderId) async {
    await initialize();
    await _plugin.cancel(id: _notificationId(reminderId));
  }

  Future<bool> hasPendingReminder(String reminderId) async {
    await initialize();
    final id = _notificationId(reminderId);
    final requests = await _plugin.pendingNotificationRequests();
    return requests.any((request) => request.id == id);
  }
}
