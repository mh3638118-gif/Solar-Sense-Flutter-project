class AppConfig {
  static const String pocketBaseUrl = String.fromEnvironment(
    'POCKETBASE_URL',
    defaultValue: 'http://100.90.147.44:8090',
  );
}
