import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

// Android and other Dart IO targets use the broker's MQTT TCP listener.
MqttClient createPlatformMqttClient({
  required String host,
  required String clientId,
  required int tcpPort,
  required int webSocketPort,
  required String webSocketPath,
  required String webSocketScheme,
  required bool useTls,
}) {
  final client = MqttServerClient.withPort(host, clientId, tcpPort)
    ..secure = useTls;
  return client;
}
