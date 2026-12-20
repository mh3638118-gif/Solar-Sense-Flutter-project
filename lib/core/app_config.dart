
/// Runtime configuration for PocketBase and MQTT.
class AppConfig {
  static const String pocketBaseUrl = String.fromEnvironment(
    'POCKETBASE_URL',
    defaultValue: 'http://100.90.147.44:8090',
  );

  static const String mqttHost = String.fromEnvironment(
    'MQTT_HOST',
    defaultValue: '100.90.147.44',
  );

  static const int mqttPort = int.fromEnvironment(
    'MQTT_PORT',
    defaultValue: 1883,
  );

  static const int mqttWebSocketPort = int.fromEnvironment(
    'MQTT_WS_PORT',
    defaultValue: 9001,
  );

  static const String mqttWebSocketPath = String.fromEnvironment(
    'MQTT_WS_PATH',
    defaultValue: '/mqtt',
  );

  // Enter your actual Mosquitto credentials below.
  static const String mqttUsername = 'esp32admin';
  static const String mqttPassword = 'anythingB2#';

  static const bool mqttAllowAnonymous = false;
  static const bool mqttUseTls = false;

  static const String mqttWebSocketScheme = String.fromEnvironment(
    'MQTT_WS_SCHEME',
    defaultValue: 'ws',
  );
}
