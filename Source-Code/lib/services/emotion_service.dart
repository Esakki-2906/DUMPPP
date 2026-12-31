class EmotionService {
  static const Map<String, List<String>> _keywords = {
    'Overwhelmed': ['overwhelmed', 'too much', 'drowning', 'swamped', 'burnout'],
    'Anxious': ['anxious', 'worried', 'nervous', 'panic', 'stress', 'stressed'],
    'Frustrated': ['angry', 'frustrated', 'annoyed', 'mad', 'unfair', 'stuck'],
    'Sad': ['sad', 'lonely', 'down', 'cry', 'hurt', 'empty', 'miss'],
    'Tired': ['tired', 'exhausted', 'drained', 'sleepy', 'fatigue', 'worn out'],
    'Grateful': ['grateful', 'thankful', 'blessed', 'appreciate', 'lucky'],
    'Hopeful': ['hopeful', 'better', 'excited', 'optimistic', 'proud', 'ready'],
    'Calm': ['calm', 'peace', 'quiet', 'relaxed', 'okay', 'fine'],
  };

  static const Map<String, String> _reflections = {
    'Overwhelmed':
        'You do not have to carry everything at once. Take one slow breath and pick just one gentle next step.',
    'Anxious':
        'Your mind is trying to protect you. Notice three quiet things around you and let your shoulders drop.',
    'Frustrated':
        'It makes sense to feel frustrated when things feel out of control. Letting it out here gives it space to pass.',
    'Sad':
        'It is okay to feel heavy right now. Give yourself the same kindness you would offer a close friend.',
    'Tired':
        'Rest is not a reward you have to earn. You have done enough for today.',
    'Grateful':
        'Holding onto small bright moments helps anchor the whole day. Thank yourself for noticing them.',
    'Hopeful':
        'That spark of hope matters. Let it sit quietly with you without rushing what comes next.',
    'Calm':
        'Notice how steady this moment feels. Enjoy the quiet space you just created for yourself.',
  };

  List<String> detectEmotions(String transcript) {
    final lower = transcript.toLowerCase();
    final scores = <String, int>{};
    for (final entry in _keywords.entries) {
      var score = 0;
      for (final word in entry.value) {
        if (lower.contains(word)) score++;
      }
      if (score > 0) scores[entry.key] = score;
    }
    if (scores.isEmpty) return ['Calm'];
    final sorted = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(2).map((e) => e.key).toList();
  }

  String generateReflection(List<String> emotions) {
    final primary = emotions.isNotEmpty ? emotions.first : 'Calm';
    return _reflections[primary] ?? _reflections['Calm']!;
  }
}
