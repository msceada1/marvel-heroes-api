import 'dart:async';
import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';
import '../model/hero_item.dart';

class MotionPicker {
  MotionPicker({this.threshold = 12, this.minInterval = const Duration(milliseconds: 1200)});

  final double threshold;
  final Duration minInterval;
  final Random _random = Random();
  StreamSubscription<UserAccelerometerEvent>? _subscription;
  DateTime? _lastShake;

  // RETO UD3 A2: suscribirse al sensor, calcular magnitud, umbral y pausa.
  void start(List<HeroItem> Function() getCatalog,
      void Function(HeroItem) onShake, void Function(Object) onError) {
    _subscription?.cancel();
    _lastShake = null;
    _subscription = userAccelerometerEventStream(
      samplingPeriod: SensorInterval.gameInterval,
    ).listen(
      (event) {
        final magnitude =
            sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
        if (magnitude < threshold) return;
        final now = DateTime.now();
        final last = _lastShake;
        if (last != null && now.difference(last) < minInterval) return;
        final catalog = getCatalog();
        if (catalog.isEmpty) return;
        _lastShake = now;
        onShake(catalog[_random.nextInt(catalog.length)]);
      },
      onError: (Object error) {
        _subscription?.cancel();
        _subscription = null;
        onError(error);
      },
      cancelOnError: true,
    );
  }

  Future<void> stop() async {
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel();
  }
}
