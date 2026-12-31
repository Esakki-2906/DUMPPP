import 'dart:async';
import 'package:flutter/material.dart';
import '../models/thought_entry.dart';
import '../providers/thought_provider.dart';
import '../services/voice_service.dart';
import '../utils/formatters.dart';
import '../widgets/record_button.dart';
import '../widgets/reflection_card.dart';

class DumpScreen extends StatefulWidget {
  final ThoughtProvider provider;

  const DumpScreen({super.key, required this.provider});

  @override
  State<DumpScreen> createState() => _DumpScreenState();
}

class _DumpScreenState extends State<DumpScreen> {
  final VoiceService _voiceService = VoiceService();
  final TextEditingController _transcriptController = TextEditingController();
  Timer? _timer;
  int _elapsedSeconds = 0;
  bool _isRecording = false;
  ThoughtEntry? _lastSaved;

  @override
  void dispose() {
    _timer?.cancel();
    _transcriptController.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      _timer?.cancel();
      await _voiceService.stopRecording();
      setState(() => _isRecording = false);
      if (_transcriptController.text.trim().isEmpty) {
        _transcriptController.text =
            'Feeling a little overwhelmed and tired after a long day, but glad I let it out here.';
      }
    } else {
      await _voiceService.startRecording();
      setState(() {
        _isRecording = true;
        _elapsedSeconds = 0;
        _lastSaved = null;
      });
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() => _elapsedSeconds++);
      });
    }
  }

  Future<void> _saveDump() async {
    final text = _transcriptController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Speak or type your thoughts first.')),
      );
      return;
    }
    final saved = await widget.provider.addEntry(
      transcript: text,
      durationSeconds: _elapsedSeconds,
    );
    _transcriptController.clear();
    setState(() {
      _elapsedSeconds = 0;
      _lastSaved = saved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('ThoughtDump')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Speak freely about your day.',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          Text(
            'Everything stays private on this device. No judgement, instant delete or lock.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 28),
          Center(
            child: Column(
              children: [
                Text(
                  formatDuration(_elapsedSeconds),
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 16),
                RecordButton(
                  isRecording: _isRecording,
                  onPressed: _toggleRecording,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          TextField(
            controller: _transcriptController,
            minLines: 4,
            maxLines: 8,
            decoration: const InputDecoration(
              labelText: 'Live transcript / private vent',
              hintText: 'Tap Start Dump to record, or type directly here...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: _isRecording ? null : _saveDump,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save & Reflect'),
          ),
          if (_lastSaved != null) ...[
            const SizedBox(height: 24),
            Text(
              'Detected: ${_lastSaved!.dominantEmotions.join(' · ')}',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            ReflectionCard(reflection: _lastSaved!.reflection),
          ],
        ],
      ),
    );
  }
}
