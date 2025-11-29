import 'package:flutter/material.dart';

class RatibScreen extends StatelessWidget {
  const RatibScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ratib')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'This page will later contain Ratib / wirid content approved by local scholars.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
