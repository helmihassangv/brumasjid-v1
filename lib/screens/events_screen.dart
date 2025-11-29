import 'package:flutter/material.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final List<AppEvent> _allEvents = demoEvents;
  String _selectedFilter = 'All';

  List<AppEvent> get _filteredEvents {
    final now = DateTime.now();

    return _allEvents.where((e) {
      switch (_selectedFilter) {
        case 'Upcoming':
          return e.dateTime.isAfter(now);
        case 'Past':
          return e.dateTime.isBefore(now);
        default:
          return true;
      }
    }).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredEvents;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events & Programs'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                DropdownButton<String>(
                  value: _selectedFilter,
                  items: const [
                    DropdownMenuItem(value: 'All', child: Text('All events')),
                    DropdownMenuItem(
                        value: 'Upcoming', child: Text('Upcoming')),
                    DropdownMenuItem(value: 'Past', child: Text('Past')),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _selectedFilter = value);
                  },
                ),
                const Spacer(),
                Text(
                  '${filtered.length} events',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final event = filtered[index];
                  return _buildEventCard(event);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(AppEvent event) {
    final dateStr =
        '${event.dateTime.day}/${event.dateTime.month}/${event.dateTime.year}';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: [
              _buildTagChip(event.tag),
              if (event.isFeatured) _buildTagChip('Featured', isGold: true),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            event.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            event.description,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_month, size: 16, color: Colors.green),
              const SizedBox(width: 6),
              Text(
                dateStr,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTagChip(String label, {bool isGold = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isGold ? const Color(0xFFFFC857) : const Color(0xFF1E272E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isGold ? Colors.black87 : Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// ===== MODEL + DEMO DATA =====

class AppEvent {
  final String title;
  final String description;
  final DateTime dateTime;
  final String tag;
  final bool isFeatured;

  AppEvent({
    required this.title,
    required this.description,
    required this.dateTime,
    required this.tag,
    this.isFeatured = false,
  });
}

final List<AppEvent> demoEvents = [
  AppEvent(
    title: 'Qiamullail & Tahajjud Night @ Masjid Jxxxxxx',
    description: 'Special night prayer session with dua and reflection.',
    dateTime: DateTime(2025, 11, 20, 22, 0),
    tag: 'qiamullail',
    isFeatured: true,
  ),
  AppEvent(
    title: 'Kuliah Subuh – Masjid Pulaie',
    description: 'Religious talk setiap Ahad selepas solat Subuh.',
    dateTime: DateTime(2025, 11, 16, 5, 30),
    tag: 'ceramah',
  ),
];
