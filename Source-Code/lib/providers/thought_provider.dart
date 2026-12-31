import 'package:flutter/foundation.dart';
import '../models/thought_entry.dart';
import '../services/emotion_service.dart';
import '../services/storage_service.dart';

class ThoughtProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final EmotionService _emotionService = EmotionService();
  List<ThoughtEntry> _entries = [];

  List<ThoughtEntry> get entries => List.unmodifiable(_entries);

  Future<void> load() async {
    _entries = await _storage.loadEntries();
    notifyListeners();
  }

  Future<ThoughtEntry> addEntry({
    required String transcript,
    required int durationSeconds,
    String? audioPath,
  }) async {
    final emotions = _emotionService.detectEmotions(transcript);
    final reflection = _emotionService.generateReflection(emotions);
    final entry = ThoughtEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      durationSeconds: durationSeconds,
      audioPath: audioPath,
      transcript: transcript.trim(),
      dominantEmotions: emotions,
      reflection: reflection,
    );
    _entries = [entry, ..._entries];
    await _storage.saveEntries(_entries);
    notifyListeners();
    return entry;
  }

  Future<void> toggleLock(String id) async {
    _entries = _entries
        .map((e) => e.id == id ? e.copyWith(isLocked: !e.isLocked) : e)
        .toList();
    await _storage.saveEntries(_entries);
    notifyListeners();
  }

  Future<void> deleteEntry(String id) async {
    _entries = _entries.where((e) => e.id != id).toList();
    await _storage.saveEntries(_entries);
    notifyListeners();
  }

  Future<void> clearAll() async {
    _entries = [];
    await _storage.saveEntries(_entries);
    notifyListeners();
  }
}
