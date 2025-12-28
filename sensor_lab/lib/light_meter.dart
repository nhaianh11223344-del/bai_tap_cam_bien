import 'dart:async';

import 'package:flutter/material.dart';
import 'package:light_sensor/light_sensor.dart';

class LightMeter extends StatefulWidget {
  const LightMeter({super.key});

  @override
  State<LightMeter> createState() => _LightMeterState();
}

class _LightMeterState extends State<LightMeter> {
  int _luxValue = 0;
  StreamSubscription<int>? _subscription;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  Future<void> _startListening() async {
    try {
      final hasSensor = await LightSensor.hasSensor();
      if (!hasSensor) {
        return;
      }

      _subscription = LightSensor.luxStream().listen((lux) {
        if (!mounted) return;
        setState(() => _luxValue = lux);
      });
    } catch (_) {
      // Keep UI minimal per spec; ignore errors.
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  String _getLightStatus(int lux) {
    if (lux < 100) return 'Tối om (Phòng kín)';
    if (lux < 500) return 'Sáng vừa (Trong nhà)';
    return 'Rất sáng (Ngoài trời)';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _luxValue < 50;

    return Scaffold(
      backgroundColor: isDark ? Colors.black87 : Colors.white,
      appBar: AppBar(
        title: const Text('Light Meter'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lightbulb, size: 120, color: Colors.orangeAccent),
            const SizedBox(height: 20),
            Text(
              '$_luxValue Lux',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _getLightStatus(_luxValue),
              style: TextStyle(
                fontSize: 24,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
