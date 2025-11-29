import 'package:flutter/foundation.dart';

class Gamification {
  static final ValueNotifier<int> points = ValueNotifier<int>(0);

  static void addPoints(int value) {
    points.value += value;
  }

  static String levelForPoints(int p) {
    if (p >= 200) return 'Gold';
    if (p >= 100) return 'Silver';
    if (p >= 50) return 'Bronze';
    return 'New Helper';
  }
}
