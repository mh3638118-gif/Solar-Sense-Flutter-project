import 'package:pocketbase/pocketbase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_config.dart';

class PocketBaseService {
  PocketBaseService._(this.client);
  final PocketBase client;

  static Future<PocketBaseService> create() async {
    final prefs = await SharedPreferences.getInstance();
    final store = AsyncAuthStore(
      save: (data) async => prefs.setString('pb_auth', data),
      initial: prefs.getString('pb_auth'),
      clear: () async => prefs.remove('pb_auth'),
    );
    return PocketBaseService._(
      PocketBase(AppConfig.pocketBaseUrl, authStore: store),
    );
  }

  bool get isAuthenticated => client.authStore.isValid;
  String? get userId => client.authStore.record?.id;
  String? get userEmail => client.authStore.record?.get<String>('email');

  Future<void> login(String email, String password) async {
    await client.collection('users').authWithPassword(email, password);
  }

  Future<void> register(String email, String password, String passwordConfirm,
      String name) async {
    await client.collection('users').create(body: {
      'email': email,
      'password': password,
      'passwordConfirm': passwordConfirm,
      'name': name,
    });
    await login(email, password);
  }

  Future<void> logout() async => client.authStore.clear();
}
