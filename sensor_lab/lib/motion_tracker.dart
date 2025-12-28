import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MotionTracker extends StatefulWidget {
  const MotionTracker({super.key});

  @override
  State<MotionTracker> createState() => _MotionTrackerState();
}

class _MotionTrackerState extends State<MotionTracker> {
  int _shakeCount = 0;
  static const double _shakeThreshold = 15.0;
  DateTime _lastShakeTime = DateTime.now();
  Color _bgColor = Colors.blueGrey;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Scaffold(
        backgroundColor: _bgColor,
        appBar: AppBar(title: const Text('Motion Tracker - Shake to Count')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Bài Motion Tracker cần cảm biến gia tốc.\n\n'
              'Flutter Web (Chrome) thường không cung cấp accelerometer, nên sẽ tải mãi.\n\n'
              'Hãy chạy trên Android/iOS để dùng cảm biến.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(title: const Text('Motion Tracker - Shake to Count')),
      body: StreamBuilder<UserAccelerometerEvent>(
        stream: userAccelerometerEventStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final event = snapshot.data!;
          final double acceleration = sqrt(
            event.x * event.x + event.y * event.y + event.z * event.z,
          );

          if (acceleration > _shakeThreshold) {
            final now = DateTime.now();
            if (now.difference(_lastShakeTime).inMilliseconds > 500) {
              _lastShakeTime = now;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                setState(() {
                  _shakeCount++;
                  _bgColor = Colors
                      .primaries[Random().nextInt(Colors.primaries.length)];
                });
              });
            }
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.vibration, size: 80, color: Colors.white),
                const SizedBox(height: 20),
                Text(
                  'SHAKE COUNT: $_shakeCount',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Gia tốc hiện tại:\n${acceleration.toStringAsFixed(2)} m/s²',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
