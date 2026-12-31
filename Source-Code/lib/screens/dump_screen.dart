import 'package:flutter/material.dart';

class DumpScreen extends StatelessWidget {
  const DumpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ThoughtDump')),
      body: const Center(
        child: Text('Speak freely — your safe, judgement-free space.'),
      ),
    );
  }
}
