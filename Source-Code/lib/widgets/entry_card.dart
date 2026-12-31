import 'package:flutter/material.dart';
import '../models/thought_entry.dart';

class EntryCard extends StatelessWidget {
  final ThoughtEntry entry;
  final VoidCallback onTap;

  const EntryCard({
    super.key,
    required this.entry,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(
          entry.isLocked ? 'Locked entry' : entry.transcript,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(entry.dominantEmotions.join(' · ')),
        trailing: Icon(
          entry.isLocked ? Icons.lock_rounded : Icons.chevron_right_rounded,
        ),
      ),
    );
  }
}
