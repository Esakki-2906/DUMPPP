import 'package:flutter/material.dart';

class EmotionChip extends StatelessWidget {
  final String label;
  final Color color;

  const EmotionChip({
    super.key,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: color.withValues(alpha: 0.16),
      side: BorderSide.none,
    );
  }
}
