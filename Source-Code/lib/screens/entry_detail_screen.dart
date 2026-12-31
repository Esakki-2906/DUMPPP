import 'package:flutter/material.dart';
import '../models/emotion_type.dart';
import '../models/thought_entry.dart';
import '../providers/thought_provider.dart';
import '../utils/formatters.dart';
import '../widgets/emotion_chip.dart';
import '../widgets/reflection_card.dart';

class EntryDetailScreen extends StatelessWidget {
  final String entryId;
  final ThoughtProvider provider;

  const EntryDetailScreen({
    super.key,
    required this.entryId,
    required this.provider,
  });

  EmotionType _toEmotionType(String label) {
    return EmotionType.values.firstWhere(
      (e) => e.label.toLowerCase() == label.toLowerCase(),
      orElse: () => EmotionType.calm,
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete entry?'),
        content: const Text(
          'This removes your recording and transcript immediately from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await provider.deleteEntry(entryId);
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        final match = provider.entries.where((e) => e.id == entryId);
        if (match.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Entry Detail')),
            body: const Center(child: Text('Entry deleted.')),
          );
        }
        final ThoughtEntry entry = match.first;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Entry Detail'),
            actions: [
              IconButton(
                tooltip: entry.isLocked ? 'Unlock entry' : 'Lock entry',
                icon: Icon(
                  entry.isLocked
                      ? Icons.lock_rounded
                      : Icons.lock_open_rounded,
                ),
                onPressed: () => provider.toggleLock(entry.id),
              ),
              IconButton(
                tooltip: 'Delete entry',
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _confirmDelete(context),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: entry.dominantEmotions.map((label) {
                  final type = _toEmotionType(label);
                  return EmotionChip(label: label, color: type.color);
                }).toList(),
              ),
              const SizedBox(height: 12),
              Text(
                'Duration: ${formatDuration(entry.durationSeconds)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              if (entry.isLocked)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.lock_rounded, size: 36),
                        SizedBox(height: 12),
                        Text('This entry is locked. Tap the lock icon to view.'),
                      ],
                    ),
                  ),
                )
              else ...[
                Text(
                  entry.transcript,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                Text(
                  'Calming reflection',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                ReflectionCard(reflection: entry.reflection),
              ],
            ],
          ),
        );
      },
    );
  }
}
