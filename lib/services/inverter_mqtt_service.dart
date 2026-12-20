import 'dart:async';
import 'dart:convert';

import 'package:mqtt_client/mqtt_client.dart';

import '../core/app_config.dart';
import '../models/inverter_snapshot.dart';
import '../models/inverter_telemetry.dart';
import 'inverter_log_service.dart';
import 'mqtt_client_factory.dart';

/// Handles MQTT transport, reconnects, topic parsing, and live state updates.
class InverterMqttService {
  InverterMqttService(this._logs);

  final InverterLogService _logs;
  final _connectionController =
      StreamController<InverterConnectionState>.broadcast();
  final _snapshotController = StreamController<InverterSnapshot>.broadcast();

  MqttClient? _client;
  StreamSubscription? _messageSub;
  Timer? _retryTimer;
  bool _disposed = false;
  bool _connecting = false;
  int _retrySeconds = 2;
  final Map<String, dynamic> _individualFields = {};

  InverterConnectionState connectionState =
      InverterConnectionState.disconnected;
  InverterSnapshot snapshot = const InverterSnapshot();

  Stream<InverterConnectionState> get connectionChanges =>
      Stream.multi((controller) {
        controller.add(connectionState);
        final sub = _connectionController.stream.listen(controller.add);
        controller.onCancel = sub.cancel;
      });

  Stream<InverterSnapshot> get snapshotChanges =>
      Stream.multi((controller) {
        controller.add(snapshot);
        final sub = _snapshotController.stream.listen(controller.add);
        controller.onCancel = sub.cancel;
      });

  Future<void> connect() async {
    if (_disposed || _connecting ||
        connectionState == InverterConnectionState.connected) {
      return;
    }

    _connecting = true;
    _retryTimer?.cancel();
    _setConnection(InverterConnectionState.connecting);

    try {
      final clientId = 'ss-${DateTime.now().microsecondsSinceEpoch}';
      final client = createPlatformMqttClient(
        host: AppConfig.mqttHost,
        clientId: clientId,
        tcpPort: AppConfig.mqttPort,
        webSocketPort: AppConfig.mqttWebSocketPort,
        webSocketPath: AppConfig.mqttWebSocketPath,
        webSocketScheme: AppConfig.mqttWebSocketScheme,
        useTls: AppConfig.mqttUseTls,
      );

      client
        ..setProtocolV311()
        ..logging(on: false)
        ..keepAlivePeriod = 30
        ..connectTimeoutPeriod = 8000
        ..autoReconnect = false
        ..resubscribeOnAutoReconnect = false
        ..onConnected = () {
          _retrySeconds = 2;
          _setConnection(InverterConnectionState.connected);
        }
        ..onDisconnected = _handleDisconnect
        ..connectionMessage = MqttConnectMessage()
            .withClientIdentifier(clientId)
            .startClean()
            .withWillQos(MqttQos.atLeastOnce)
            .withWillTopic('inverter/status')
            .withWillMessage('offline');

      _client = client;
      if (AppConfig.mqttUsername.isEmpty && !AppConfig.mqttAllowAnonymous) {
        throw StateError(
          'MQTT credentials are not configured. Set MQTT_USERNAME and MQTT_PASSWORD, '
          'or explicitly enable MQTT_ALLOW_ANONYMOUS for an anonymous broker.',
        );
      }
      final username = AppConfig.mqttUsername.isEmpty
          ? null
          : AppConfig.mqttUsername;
      final password = AppConfig.mqttPassword.isEmpty
          ? null
          : AppConfig.mqttPassword;

      await client.connect(username, password);
      if (_disposed) {
        client.disconnect();
        return;
      }

      if (client.connectionStatus?.state != MqttConnectionState.connected) {
        throw StateError('The MQTT broker did not accept the connection.');
      }

      client.subscribe('inverter/#', MqttQos.atMostOnce);
      await _messageSub?.cancel();
      _messageSub = client.updates?.listen(
        _handleMessages,
        onError: (_) => _handleDisconnect(),
        onDone: _handleDisconnect,
      );
      _setConnection(InverterConnectionState.connected);
    } catch (_) {
      await _messageSub?.cancel();
      _messageSub = null;
      _client?.onDisconnected = null;
      _client?.disconnect();
      _setConnection(InverterConnectionState.error);
      _scheduleReconnect();
    } finally {
      _connecting = false;
    }
  }

  void _handleDisconnect() {
    if (_disposed) return;
    _setConnection(InverterConnectionState.disconnected);
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_disposed || _retryTimer?.isActive == true) return;
    final delay = _retrySeconds;
    _retrySeconds = (_retrySeconds * 2).clamp(2, 30).toInt();
    _retryTimer = Timer(Duration(seconds: delay), () {
      if (!_disposed) unawaited(connect());
    });
  }

  void _setConnection(InverterConnectionState state) {
    connectionState = state;
    if (!_connectionController.isClosed) _connectionController.add(state);
  }

  void _emitSnapshot(InverterSnapshot next) {
    snapshot = next;
    if (!_snapshotController.isClosed) _snapshotController.add(next);
  }

  void _handleMessages(dynamic messages) {
    if (messages == null) return;
    for (final dynamic received in messages) {
      final publish = received.payload as MqttPublishMessage;
      final payload = MqttPublishPayload.bytesToStringAsString(
        publish.payload.message,
      );
      _handleTopic(received.topic, payload, publish.header?.retain ?? false);
    }
  }

  void _handleTopic(String topic, String payload, bool retained) {
    final value = payload.trim();
    if (topic == 'inverter/status') {
      final status = value.toLowerCase();
      if (status == 'online' || status == 'offline') {
        _emitSnapshot(snapshot.copyWith(inverterOnline: status == 'online'));
      }
      return;
    }
    if (topic == 'inverter/mode') {
      _emitSnapshot(snapshot.copyWith(operatingMode: value));
      return;
    }
    if (topic == 'inverter/warnings') {
      _emitSnapshot(snapshot.copyWith(warnings: value));
      return;
    }
    if (topic == 'inverter/info/protocol') {
      _emitSnapshot(snapshot.copyWith(protocol: value));
      return;
    }
    if (topic == 'inverter/info/firmware') {
      _emitSnapshot(snapshot.copyWith(firmware: value));
      return;
    }
    if (topic == 'inverter/info/ratings') {
      _emitSnapshot(snapshot.copyWith(rawRatings: value));
      return;
    }
    if (topic.startsWith('inverter/ratings/')) {
      final key = topic.substring('inverter/ratings/'.length);
      final ratings = Map<String, String>.from(snapshot.ratings)..[key] = value;
      _emitSnapshot(snapshot.copyWith(ratings: ratings));
      return;
    }
    if (topic == 'inverter/stats/qpigs_ok') {
      _emitSnapshot(snapshot.copyWith(qpigsOk: value));
      return;
    }
    if (topic == 'inverter/stats/qpigs_fail') {
      _emitSnapshot(snapshot.copyWith(qpigsFail: value));
      return;
    }

    // Individual QPIGS topics keep the live screen useful if state JSON is absent.
    if (topic.startsWith('inverter/qpigs/')) {
      if (retained) return;
      final key = topic.substring('inverter/qpigs/'.length);
      if (key == 'status_bits') {
        _individualFields[key] = value;
      } else {
        final number = double.tryParse(value);
        if (number == null || !number.isFinite) return;
        _individualFields[key] = number;
      }
      final now = DateTime.now();
      final partial = InverterTelemetry.tryParse(
        _individualFields,
        recordedAt: now,
        rawResponse: jsonEncode(_individualFields),
      );
      if (partial != null) {
        _emitSnapshot(snapshot.copyWith(
          telemetry: partial,
          lastTelemetryAt: now,
        ));
      }
      return;
    }

    if (topic != 'inverter/state') return;

    // Firmware sends live state without retain; retained state is never logged.
    if (retained) return;

    try {
      final decoded = jsonDecode(value);
      if (decoded is! Map<String, dynamic>) return;
      final now = DateTime.now();
      final telemetry = InverterTelemetry.tryParse(
        decoded,
        recordedAt: now,
        rawResponse: value,
      );
      if (telemetry == null) return;

      _emitSnapshot(snapshot.copyWith(
        telemetry: telemetry,
        lastTelemetryAt: now,
      ));
      // Persist off the MQTT callback so database latency cannot block updates.
      unawaited(_persist(telemetry));
    } on FormatException {
      // A malformed packet is ignored; the next valid telemetry remains usable.
    } catch (_) {
      // Unexpected payload errors must not terminate the MQTT stream.
    }
  }

  Future<void> _persist(InverterTelemetry telemetry) async {
    try {
      await _logs.saveTelemetry(
        telemetry,
        operatingMode: snapshot.operatingMode,
        warnings: snapshot.warnings,
      );
    } catch (_) {
      // Live monitoring remains available if local storage temporarily fails.
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    _retryTimer?.cancel();
    await _messageSub?.cancel();
    _client?.onDisconnected = null;
    _client?.disconnect();
    await _connectionController.close();
    await _snapshotController.close();
  }
}
