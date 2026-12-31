import 'package:flutter/material.dart';

enum EmotionType {
  calm,
  anxious,
  frustrated,
  sad,
  tired,
  overwhelmed,
  grateful,
  hopeful;

  String get label {
    switch (this) {
      case EmotionType.calm:
        return 'Calm';
      case EmotionType.anxious:
        return 'Anxious';
      case EmotionType.frustrated:
        return 'Frustrated';
      case EmotionType.sad:
        return 'Sad';
      case EmotionType.tired:
        return 'Tired';
      case EmotionType.overwhelmed:
        return 'Overwhelmed';
      case EmotionType.grateful:
        return 'Grateful';
      case EmotionType.hopeful:
        return 'Hopeful';
    }
  }

  Color get color {
    switch (this) {
      case EmotionType.calm:
        return const Color(0xFF4F8A8B);
      case EmotionType.anxious:
        return const Color(0xFFE09F3E);
      case EmotionType.frustrated:
        return const Color(0xFFD66853);
      case EmotionType.sad:
        return const Color(0xFF6B81A8);
      case EmotionType.tired:
        return const Color(0xFF8D7B8E);
      case EmotionType.overwhelmed:
        return const Color(0xFFB56576);
      case EmotionType.grateful:
        return const Color(0xFF6A994E);
      case EmotionType.hopeful:
        return const Color(0xFF52B788);
    }
  }

  IconData get icon {
    switch (this) {
      case EmotionType.calm:
        return Icons.spa_outlined;
      case EmotionType.anxious:
        return Icons.air_rounded;
      case EmotionType.frustrated:
        return Icons.bolt_rounded;
      case EmotionType.sad:
        return Icons.water_drop_outlined;
      case EmotionType.tired:
        return Icons.bedtime_outlined;
      case EmotionType.overwhelmed:
        return Icons.waves_rounded;
      case EmotionType.grateful:
        return Icons.favorite_outline_rounded;
      case EmotionType.hopeful:
        return Icons.wb_sunny_outlined;
    }
  }
}
