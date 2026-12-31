import 'package:flutter/material.dart';

class RecordButton extends StatelessWidget {
  final bool isRecording;
  final VoidCallback onPressed;

  const RecordButton({
    super.key,
    required this.isRecording,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(isRecording ? Icons.stop_rounded : Icons.mic_rounded),
      label: Text(isRecording ? 'Stop' : 'Start Dump'),
      style: FilledButton.styleFrom(
        backgroundColor: isRecording ? scheme.error : scheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
      ),
    );
  }
}
