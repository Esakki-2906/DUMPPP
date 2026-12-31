import 'package:flutter/material.dart';
import '../providers/thought_provider.dart';
import '../widgets/entry_card.dart';
import 'entry_detail_screen.dart';

class JournalScreen extends StatefulWidget {
  final ThoughtProvider provider;

  const JournalScreen({super.key, required this.provider});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final entries = widget.provider.entries.where((e) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return e.transcript.toLowerCase().contains(q) ||
          e.dominantEmotions.any((m) => m.toLowerCase().contains(q));
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Journal')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.trim()),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: 'Search thoughts or emotions...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? const Center(
                    child: Text('No entries yet. Start a dump to begin.'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: entries.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      return EntryCard(
                        entry: entry,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => EntryDetailScreen(
                                entryId: entry.id,
                                provider: widget.provider,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
