import 'package:flutter/material.dart';

class YasinScreen extends StatelessWidget {
  const YasinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Surah Yasin')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'This page will later contain Surah Yasin text or link to authorised official source.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
