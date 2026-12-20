# Solar Sense inverter monitoring setup

## What was added

- MQTT service for the existing `inverter/#` topic tree.
- Riverpod providers for connection state, live telemetry, and local history.
- Safe parsing of the actual ESP32 `inverter/state` JSON fields.
- Local inserts into the existing Drift `inverter_log_entries` table.
- Live monitoring, historical graphs, and inverter information screens.
- Dashboard entry using the existing Solar Sense green theme.

PocketBase collections and the existing synchronization service were not changed.
The database schema version was not changed; the existing version-2 table is reused.

## Dependencies

From the Flutter project root:

```bash
flutter pub get
```

The project uses `mqtt_client` for MQTT and `fl_chart` for graphs.

## Android / MQTT TCP

Connect the Android device to your Tailscale network first. Then launch with the broker configuration:

```bash
flutter run \
  --dart-define=MQTT_HOST=100.90.147.44 \
  --dart-define=MQTT_PORT=1883 \
  --dart-define=MQTT_USERNAME=YOUR_MQTT_USERNAME \
  --dart-define=MQTT_PASSWORD=YOUR_MQTT_PASSWORD
```

The application does not attempt anonymous access by default. If the broker is
intentionally configured for anonymous access, explicitly add:

```bash
--dart-define=MQTT_ALLOW_ANONYMOUS=true
```

Do not commit credentials to source control. Build-time defines are included in
the compiled application, so use a dedicated, restricted MQTT account and broker
ACLs rather than an administrator account.

## Flutter Web / MQTT WebSockets

Browsers cannot open a raw MQTT TCP socket to port 1883. Configure a separate
Mosquitto listener using the WebSockets protocol and the same authentication
policy as the TCP listener. Example Mosquitto configuration (adapt the port,
password file, and bind address to your server policy):

```conf
listener 9001
protocol websockets
allow_anonymous false
password_file /etc/mosquitto/passwd
```

Then run the web build with the WebSocket endpoint:

```bash
flutter run -d chrome \
  --dart-define=MQTT_HOST=100.90.147.44 \
  --dart-define=MQTT_WS_PORT=9001 \
  --dart-define=MQTT_WS_PATH=/mqtt \
  --dart-define=MQTT_WS_SCHEME=ws \
  --dart-define=MQTT_USERNAME=YOUR_MQTT_USERNAME \
  --dart-define=MQTT_PASSWORD=YOUR_MQTT_PASSWORD
```

`MQTT_WS_PATH` must match the path configured/served by the Mosquitto WebSocket
listener. Use `MQTT_WS_SCHEME=wss` when the WebSocket listener is protected by
TLS and the browser page is served over HTTPS. Browsers block insecure `ws://`
connections from an HTTPS page.

## Logging behavior

Every valid, non-retained `inverter/state` message is logged. The supplied ESP32
firmware publishes this topic approximately every three seconds and does not
retain it. Retained state packets are ignored so a broker's old retained message
cannot become a new historical reading. Empty, malformed, non-object, and
non-numeric-only payloads are ignored. Missing individual fields remain null.

At a three-second interval this is approximately 28,800 rows per day, or
864,000 rows per 30 days. This preserves the requested full sample history and
keeps each insert small. The graph query averages rows into time buckets in
SQLite and returns at most about 900 points per selected period, so long-range
graphs do not load hundreds of thousands of points into Flutter. No history is
automatically deleted.

## Important deployment notes

- The phone/tablet must have Tailscale connected to reach the private broker.
- Ensure the Android app's actual `android/app/src/main/AndroidManifest.xml`
  includes `android.permission.INTERNET`.
- The existing Drift web worker and `sqlite3.wasm` files are still required for
  Flutter Web local storage.
- The supplied ZIP snapshot did not include the complete `android/` platform
  directory or all referenced assets. Keep the corresponding files from your
  working project when applying this updated source.
- No ESP32 firmware changes are included in this ZIP.
- PocketBase inverter synchronization remains a later, approval-gated stage.

## First test sequence

1. Run `flutter pub get`.
2. Run `dart run build_runner build --delete-conflicting-outputs` only if your
   local Drift generator reports generated-code drift. The table/schema itself
   was not changed in this implementation.
3. Start the app on Android while Tailscale is connected.
4. Open Inverter Monitoring and confirm MQTT connection status.
5. Confirm the ESP32 publishes `inverter/status` and `inverter/state`.
6. Check that readings update and that the History screen begins plotting them.
7. Close and reopen the app, then verify the locally saved readings remain.

If your actual Mosquitto listener uses a different WebSocket port or path, update
the `--dart-define` values; do not change the ESP32 topics.
