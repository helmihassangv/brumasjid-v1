// lib/services/data_service.dart

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

/// Mosque model used by HomeScreen
class Mosque {
  final String name;
  final String district;
  final String imam;
  final String facilities;

  Mosque({
    required this.name,
    required this.district,
    required this.imam,
    required this.facilities,
  });

  factory Mosque.fromJson(Map<String, dynamic> json) {
    return Mosque(
      name: json['name'] as String? ?? '',
      district: json['district'] as String? ?? '',
      imam: json['imam'] as String? ?? '',
      facilities: json['facilities'] as String? ?? '',
    );
  }
}

/// Event model used by HomeScreen
class AppEvent {
  final String title;
  final String mosque;
  final String date;
  final String time;
  final bool featured;

  AppEvent({
    required this.title,
    required this.mosque,
    required this.date,
    required this.time,
    required this.featured,
  });

  factory AppEvent.fromJson(Map<String, dynamic> json) {
    return AppEvent(
      title: json['title'] as String? ?? '',
      mosque: json['mosque'] as String? ?? '',
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      featured: json['featured'] as bool? ?? false,
    );
  }
}

/// Service class that loads JSON from assets/data/*.json
class DataService {
  static const String _mosquesPath = 'assets/data/mosques.json';
  static const String _eventsPath = 'assets/data/events.json';
  static const String _prayerTimesPath = 'assets/data/prayer_times.json';

  /// Load list of mosques from JSON
  Future<List<Mosque>> loadMosques() async {
    final raw = await rootBundle.loadString(_mosquesPath);
    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => Mosque.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Load list of events from JSON
  Future<List<AppEvent>> loadEvents() async {
    final raw = await rootBundle.loadString(_eventsPath);
    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => AppEvent.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Load prayer times map from JSON
  Future<Map<String, String>> loadPrayerTimes() async {
    final raw = await rootBundle.loadString(_prayerTimesPath);
    final Map<String, dynamic> map =
        jsonDecode(raw) as Map<String, dynamic>;
    return map.map(
      (key, value) => MapEntry(key, value.toString()),
    );
  }
}
