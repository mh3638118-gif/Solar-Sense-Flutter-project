import 'package:mqtt_client/mqtt_client.dart';

// Unsupported platforms fail clearly rather than attempting an invalid socket.
MqttClient createPlatformMqttClient({
  required String host,
  required String clientId,
  required int tcpPort,
  required int webSocketPort,
  required String webSocketPath,
  required String webSocketScheme,
  required bool useTls,
}) {
  throw UnsupportedError('MQTT transport is not supported on this platform.');
}
