import 'package:flutter/material.dart';

class MawlidScreen extends StatelessWidget {
  const MawlidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mawlid')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'This page will later contain Mawlid readings, programmes, or links.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
