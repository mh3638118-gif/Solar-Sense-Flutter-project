import 'package:mqtt_client/mqtt_client.dart';

// Keep dart:io and browser-only imports out of the shared service file.
import 'mqtt_client_factory_stub.dart'
    if (dart.library.io) 'mqtt_client_factory_io.dart'
    if (dart.library.html) 'mqtt_client_factory_web.dart' as platform;

MqttClient createPlatformMqttClient({
  required String host,
  required String clientId,
  required int tcpPort,
  required int webSocketPort,
  required String webSocketPath,
  required String webSocketScheme,
  required bool useTls,
}) {
  return platform.createPlatformMqttClient(
    host: host,
    clientId: clientId,
    tcpPort: tcpPort,
    webSocketPort: webSocketPort,
    webSocketPath: webSocketPath,
    webSocketScheme: webSocketScheme,
    useTls: useTls,
  );
}
