class ThoughtEntry {
  final String id;
  final DateTime createdAt;
  final int durationSeconds;
  final String? audioPath;
  final String transcript;
  final List<String> dominantEmotions;
  final String reflection;
  final bool isLocked;

  const ThoughtEntry({
    required this.id,
    required this.createdAt,
    required this.durationSeconds,
    this.audioPath,
    required this.transcript,
    required this.dominantEmotions,
    required this.reflection,
    this.isLocked = false,
  });

  ThoughtEntry copyWith({
    String? id,
    DateTime? createdAt,
    int? durationSeconds,
    String? audioPath,
    String? transcript,
    List<String>? dominantEmotions,
    String? reflection,
    bool? isLocked,
  }) {
    return ThoughtEntry(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      audioPath: audioPath ?? this.audioPath,
      transcript: transcript ?? this.transcript,
      dominantEmotions: dominantEmotions ?? this.dominantEmotions,
      reflection: reflection ?? this.reflection,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'durationSeconds': durationSeconds,
        'audioPath': audioPath,
        'transcript': transcript,
        'dominantEmotions': dominantEmotions,
        'reflection': reflection,
        'isLocked': isLocked,
      };

  factory ThoughtEntry.fromJson(Map<String, dynamic> json) {
    return ThoughtEntry(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      durationSeconds: json['durationSeconds'] as int? ?? 0,
      audioPath: json['audioPath'] as String?,
      transcript: json['transcript'] as String? ?? '',
      dominantEmotions: (json['dominantEmotions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const ['Calm'],
      reflection: json['reflection'] as String? ?? '',
      isLocked: json['isLocked'] as bool? ?? false,
    );
  }
}
