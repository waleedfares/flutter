import '../theme/kanso_theme.dart';

class IntentionItem {
  const IntentionItem({
    required this.id,
    required this.title,
    required this.tone,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final RitualTone tone;
  final bool isCompleted;

  IntentionItem copyWith({
    String? title,
    RitualTone? tone,
    bool? isCompleted,
  }) {
    return IntentionItem(
      id: id,
      title: title ?? this.title,
      tone: tone ?? this.tone,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class DailyRitual {
  const DailyRitual({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tone,
    required this.streak,
    required this.completedToday,
    required this.weekHistory,
  });

  final String id;
  final String title;
  final String subtitle;
  final RitualTone tone;
  final int streak;
  final bool completedToday;
  final List<bool> weekHistory;

  DailyRitual copyWith({
    String? title,
    String? subtitle,
    RitualTone? tone,
    int? streak,
    bool? completedToday,
    List<bool>? weekHistory,
  }) {
    return DailyRitual(
      id: id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      tone: tone ?? this.tone,
      streak: streak ?? this.streak,
      completedToday: completedToday ?? this.completedToday,
      weekHistory: weekHistory ?? this.weekHistory,
    );
  }
}

class ReflectionEntry {
  const ReflectionEntry({
    required this.id,
    required this.dateLabel,
    required this.prompt,
    required this.text,
  });

  final String id;
  final String dateLabel;
  final String prompt;
  final String text;
}

class FocusPreset {
  const FocusPreset({
    required this.label,
    required this.minutes,
    required this.subtitle,
  });

  final String label;
  final int minutes;
  final String subtitle;
}
