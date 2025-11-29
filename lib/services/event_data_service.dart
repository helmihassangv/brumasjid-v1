import '../models/app_event.dart';

class EventDataService {
  Future<List<AppEvent>> getEvents() async {
    // small fake delay to feel like loading
    await Future.delayed(const Duration(milliseconds: 300));
    return _dummyEvents;
  }
}

// --- Dummy demo data – adjust text & imagePath to your assets ---

final List<AppEvent> _dummyEvents = [
  AppEvent(
    id: '1',
    title: 'Qiamullail & Tahajjud Night @ Masjid Jxxxxxx',
    description:
        'Special night prayer session with dua and spiritual reflection.',
    dateTime: DateTime(2025, 11, 20, 4, 30),
    location: 'Masjid Jxxxxxx, Brunei-Muara',
    imamOrSpeaker: 'Imam Example',
    category: 'qiamullail',
    isFeatured: true,
    imagePath: 'assets/images/events/qiamullail.jpg', // change to your path
  ),
  AppEvent(
    id: '2',
    title: 'Religious Talk Every Sunday after Subuh – Masjid Pulaie',
    description: 'Weekly religious talk after Subuh prayers.',
    dateTime: DateTime(2025, 11, 16, 6, 30),
    location: 'Masjid Pulaie, Brunei-Muara',
    imamOrSpeaker: 'Ustaz Example',
    category: 'ceramah',
    isFeatured: false,
    imagePath: 'assets/images/events/ceramah.jpg', // change to your path
  ),
];
