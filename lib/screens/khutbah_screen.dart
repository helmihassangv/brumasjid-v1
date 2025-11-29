import 'package:flutter/material.dart';

class KhutbahScreen extends StatelessWidget {
  const KhutbahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final khutbahList = [
      {
        'title': 'Taqwa dan Amanah dalam Kehidupan Harian',
        'date': 'Jumaat, 15 November 2025',
      },
      {
        'title': 'Keluarga Sakinah sebagai Asas Masyarakat',
        'date': 'Jumaat, 22 November 2025',
      },
      {
        'title': 'Masjid Sebagai Pusat Komuniti',
        'date': 'Jumaat, 29 November 2025',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Khutbah Jumaat')),
      body: ListView.builder(
        itemCount: khutbahList.length,
        itemBuilder: (context, index) {
          final k = khutbahList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.article),
              title: Text(k['title']!),
              subtitle: Text(k['date']!),
              onTap: () {
                // Later: open PDF or detail page
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Open khutbah: ${k['title']} (coming soon)')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
