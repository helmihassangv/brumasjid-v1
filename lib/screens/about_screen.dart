import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About BruMasjid V1')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'BruMasjid Version 1 — MVP',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),

          Text('This version focuses on 6 core features:'),
          Text('• Prayer Times (clean, WhatsApp share)'),
          Text('• Qibla Compass'),
          Text('• Mosque Directory'),
          Text('• Azan Notifications (basic)'),
          Text('• Feedback & Halal Rewards'),
          Text('• Settings & About info'),

          SizedBox(height: 16),
          Text('What V1 is NOT (yet):',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Text('• No donations'),
          Text('• No education content'),
          Text('• No admin panel'),
          Text('• No complex chat or booking systems'),

          SizedBox(height: 16),
          Text('Vision for V2:'),
          Text('• Full masjid-based timing integration'),
          Text('• Admin tools'),
          Text('• Better Qibla & GPS features'),
          Text('• Deeper gamification'),
        ],
      ),
    );
  }
}
