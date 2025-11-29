import 'package:flutter/material.dart';

class ZakatScreen extends StatelessWidget {
  const ZakatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zakat & Sadaqah')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'This page gives information on Zakat & Sadaqah and can later link to MUIB official resources.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
