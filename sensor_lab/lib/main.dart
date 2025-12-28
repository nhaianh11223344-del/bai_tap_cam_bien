import 'package:flutter/material.dart';

import 'explorer_tool.dart';
import 'light_meter.dart';
import 'motion_tracker.dart';

enum DemoScreen { motion, explorer, light }

// Chọn bài muốn chạy (không có điều hướng/UX thêm).
const DemoScreen _demoScreen = DemoScreen.light;

void main() {
  runApp(const SensorLabApp());
}

class SensorLabApp extends StatelessWidget {
  const SensorLabApp({super.key});

  Widget _resolveHome() {
    switch (_demoScreen) {
      case DemoScreen.motion:
        return const MotionTracker();
      case DemoScreen.explorer:
        return const ExplorerTool();
      case DemoScreen.light:
        return const LightMeter();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sensor Lab',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey)),
      home: _resolveHome(),
    );
  }
}
