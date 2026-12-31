import 'package:flutter/material.dart';
import '../models/thought_entry.dart';

class EntryDetailScreen extends StatelessWidget {
  final ThoughtEntry entry;

  const EntryDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entry Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(entry.transcript),
      ),
    );
  }
}
