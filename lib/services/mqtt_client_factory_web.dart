import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_browser_client.dart';

// Browsers can only connect through a WebSocket listener, never raw TCP 1883.
MqttClient createPlatformMqttClient({
  required String host,
  required String clientId,
  required int tcpPort,
  required int webSocketPort,
  required String webSocketPath,
  required String webSocketScheme,
  required bool useTls,
}) {
  return MqttBrowserClient.withPort(
    '$webSocketScheme://$host$webSocketPath',
    clientId,
    webSocketPort,
  )..websocketProtocols = MqttClientConstants.protocolsSingleDefault;
}
