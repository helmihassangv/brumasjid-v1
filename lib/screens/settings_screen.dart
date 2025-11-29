import 'package:flutter/material.dart';
import '../gamification.dart';
import 'feedback_screen.dart';
import 'about_screen.dart';
import 'yasin_screen.dart';
import 'ratib_screen.dart';
import 'mawlid_screen.dart';
import 'zakat_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Resources')),
      body: ListView(
        children: [
          ValueListenableBuilder<int>(
            valueListenable: Gamification.points,
            builder: (context, points, _) {
              final level = Gamification.levelForPoints(points);
              return Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  leading: const Icon(Icons.emoji_events, color: Colors.amber),
                  title: Text('Level: $level'),
                  subtitle: Text('Points: $points'),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.rate_review),
            title: const Text('Feedback & Rewards'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FeedbackScreen()),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About BruMasjid V1'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Resources',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Surah Yasin'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const YasinScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Ratib'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RatibScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Mawlid'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MawlidScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.volunteer_activism),
            title: const Text('Zakat & Sadaqah Info'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ZakatScreen()),
              );
            },
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Azan Notifications'),
            subtitle: Text('Configurable in next version'),
          ),
        ],
      ),
    );
  }
}
