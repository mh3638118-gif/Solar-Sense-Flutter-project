import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SyncDeletionQueue {
  static const _key = 'solar_sense_pending_deletions';

  static Future<void> add(String collection, String localId) async {
    final prefs = await SharedPreferences.getInstance();
    final items = (prefs.getStringList(_key) ?? []).toList();
    final item = jsonEncode({'collection': collection, 'localId': localId});
    if (!items.contains(item)) items.add(item);
    await prefs.setStringList(_key, items);
  }

  static Future<List<Map<String, dynamic>>> read() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? [])
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();
  }

  static Future<void> remove(Map<String, dynamic> item) async {
    final prefs = await SharedPreferences.getInstance();
    final items = prefs.getStringList(_key) ?? [];
    items.remove(jsonEncode(item));
    await prefs.setStringList(_key, items);
  }
}
