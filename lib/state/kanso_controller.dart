import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/kanso_models.dart';
import '../theme/kanso_theme.dart';

class KansoController extends ChangeNotifier {
  KansoController() {
    _remainingSeconds = _presets[_selectedPresetIndex].minutes * 60;
  }

  bool _isDarkMode = false;
  int _selectedTab = 0;

  final List<IntentionItem> _intentions = [
    const IntentionItem(
      id: 'int-1',
      title: 'Draft architecture notes before noon',
      tone: RitualTone.slate,
      isCompleted: true,
    ),
    const IntentionItem(
      id: 'int-2',
      title: 'Twenty minutes of unhurried reading',
      tone: RitualTone.sage,
    ),
    const IntentionItem(
      id: 'int-3',
      title: 'Step outside without phone at dusk',
      tone: RitualTone.terracotta,
    ),
  ];

  final List<DailyRitual> _rituals = [
    const DailyRitual(
      id: 'rit-1',
      title: 'Morning Stillness',
      subtitle: '10 min breathwork',
      tone: RitualTone.sage,
      streak: 12,
      completedToday: true,
      weekHistory: [true, true, true, false, true, true, true],
    ),
    const DailyRitual(
      id: 'rit-2',
      title: 'Deep Work Block',
      subtitle: 'Single-tasking, no tabs',
      tone: RitualTone.slate,
      streak: 5,
      completedToday: false,
      weekHistory: [true, false, true, true, true, true, false],
    ),
    const DailyRitual(
      id: 'rit-3',
      title: 'Analog Wind-Down',
      subtitle: 'Paper book before sleep',
      tone: RitualTone.ochre,
      streak: 8,
      completedToday: false,
      weekHistory: [true, true, false, true, true, true, false],
    ),
  ];

  final List<ReflectionEntry> _reflections = [
    const ReflectionEntry(
      id: 'ref-1',
      dateLabel: 'Today',
      prompt: 'What deserves your quietest attention today?',
      text: 'Finishing one meaningful piece of work slowly rather than rushing three.',
    ),
    const ReflectionEntry(
      id: 'ref-2',
      dateLabel: 'Yesterday',
      prompt: 'A small moment worth keeping',
      text: 'Morning light across the desk before checking any messages.',
    ),
  ];

  static const List<FocusPreset> _presets = [
    FocusPreset(label: '5m', minutes: 5, subtitle: 'Reset'),
    FocusPreset(label: '15m', minutes: 15, subtitle: 'Quiet'),
    FocusPreset(label: '25m', minutes: 25, subtitle: 'Deep'),
    FocusPreset(label: '45m', minutes: 45, subtitle: 'Immersion'),
  ];

  int _selectedPresetIndex = 2; // 25m default
  late int _remainingSeconds;
  bool _isTimerRunning = false;
  Timer? _timer;
  int _focusMinutesToday = 35;
  final List<int> _weeklyFocusMinutes = [45, 30, 60, 25, 50, 40, 35];

  bool get isDarkMode => _isDarkMode;
  KansoPalette get palette => _isDarkMode ? KansoPalette.dark : KansoPalette.light;
  int get selectedTab => _selectedTab;
  List<IntentionItem> get intentions => List.unmodifiable(_intentions);
  List<DailyRitual> get rituals => List.unmodifiable(_rituals);
  List<ReflectionEntry> get reflections => List.unmodifiable(_reflections);
  List<FocusPreset> get presets => _presets;
  int get selectedPresetIndex => _selectedPresetIndex;
  FocusPreset get activePreset => _presets[_selectedPresetIndex];
  int get remainingSeconds => _remainingSeconds;
  bool get isTimerRunning => _isTimerRunning;
  int get focusMinutesToday => _focusMinutesToday;
  List<int> get weeklyFocusMinutes => List.unmodifiable(_weeklyFocusMinutes);

  double get timerProgress {
    final total = activePreset.minutes * 60;
    if (total == 0) return 0;
    return (1.0 - (_remainingSeconds / total)).clamp(0.0, 1.0);
  }

  double get dailyCompletionRatio {
    final total = _intentions.length + _rituals.length;
    if (total == 0) return 0;
    final done = _intentions.where((i) => i.isCompleted).length +
        _rituals.where((r) => r.completedToday).length;
    return done / total;
  }

  int get completedCount {
    return _intentions.where((i) => i.isCompleted).length +
        _rituals.where((r) => r.completedToday).length;
  }

  int get totalDailyCount => _intentions.length + _rituals.length;

  int get bestStreak {
    if (_rituals.isEmpty) return 0;
    return _rituals.map((r) => r.streak).reduce((a, b) => a > b ? a : b);
  }

  double get weeklyRitualConsistency {
    if (_rituals.isEmpty) return 0;
    var completed = 0;
    var total = 0;
    for (final ritual in _rituals) {
      for (final day in ritual.weekHistory) {
        total++;
        if (day) completed++;
      }
    }
    return total == 0 ? 0 : completed / total;
  }

  void setTab(int index) {
    if (_selectedTab == index) return;
    HapticFeedback.selectionClick();
    _selectedTab = index;
    notifyListeners();
  }

  void toggleTheme() {
    HapticFeedback.selectionClick();
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleIntention(String id) {
    final idx = _intentions.indexWhere((e) => e.id == id);
    if (idx == -1) return;
    HapticFeedback.lightImpact();
    final item = _intentions[idx];
    _intentions[idx] = item.copyWith(isCompleted: !item.isCompleted);
    notifyListeners();
  }

  bool addIntention(String title, RitualTone tone) {
    final trimmed = title.trim();
    if (trimmed.isEmpty || _intentions.length >= 3) return false;
    HapticFeedback.mediumImpact();
    _intentions.add(
      IntentionItem(
        id: 'int-${DateTime.now().microsecondsSinceEpoch}',
        title: trimmed,
        tone: tone,
      ),
    );
    notifyListeners();
    return true;
  }

  void removeIntention(String id) {
    HapticFeedback.lightImpact();
    _intentions.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void toggleRitual(String id) {
    final idx = _rituals.indexWhere((e) => e.id == id);
    if (idx == -1) return;
    HapticFeedback.lightImpact();
    final ritual = _rituals[idx];
    final nextDone = !ritual.completedToday;
    final nextHistory = List<bool>.from(ritual.weekHistory);
    if (nextHistory.isNotEmpty) {
      nextHistory[nextHistory.length - 1] = nextDone;
    }
    _rituals[idx] = ritual.copyWith(
      completedToday: nextDone,
      streak: nextDone ? ritual.streak + 1 : (ritual.streak > 0 ? ritual.streak - 1 : 0),
      weekHistory: nextHistory,
    );
    notifyListeners();
  }

  void addRitual(String title, String subtitle, RitualTone tone) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    HapticFeedback.mediumImpact();
    _rituals.add(
      DailyRitual(
        id: 'rit-${DateTime.now().microsecondsSinceEpoch}',
        title: trimmed,
        subtitle: subtitle.trim().isEmpty ? 'Daily practice' : subtitle.trim(),
        tone: tone,
        streak: 0,
        completedToday: false,
        weekHistory: const [false, false, false, false, false, false, false],
      ),
    );
    notifyListeners();
  }

  void updateTodayReflection(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    HapticFeedback.lightImpact();
    final idx = _reflections.indexWhere((r) => r.dateLabel == 'Today');
    if (idx != -1) {
      final existing = _reflections[idx];
      _reflections[idx] = ReflectionEntry(
        id: existing.id,
        dateLabel: existing.dateLabel,
        prompt: existing.prompt,
        text: trimmed,
      );
    } else {
      _reflections.insert(
        0,
        ReflectionEntry(
          id: 'ref-${DateTime.now().microsecondsSinceEpoch}',
          dateLabel: 'Today',
          prompt: 'What deserves your quietest attention today?',
          text: trimmed,
        ),
      );
    }
    notifyListeners();
  }

  void selectPreset(int index) {
    if (index < 0 || index >= _presets.length) return;
    HapticFeedback.selectionClick();
    pauseTimer();
    _selectedPresetIndex = index;
    _remainingSeconds = _presets[index].minutes * 60;
    notifyListeners();
  }

  void toggleTimer() {
    if (_isTimerRunning) {
      pauseTimer();
    } else {
      startTimer();
    }
  }

  void startTimer() {
    if (_isTimerRunning) return;
    HapticFeedback.mediumImpact();
    if (_remainingSeconds <= 0) {
      _remainingSeconds = activePreset.minutes * 60;
    }
    _isTimerRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds > 1) {
        _remainingSeconds--;
      } else {
        _remainingSeconds = 0;
        _completeSession();
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void pauseTimer() {
    if (!_isTimerRunning) return;
    HapticFeedback.lightImpact();
    _timer?.cancel();
    _timer = null;
    _isTimerRunning = false;
    notifyListeners();
  }

  void resetTimer() {
    HapticFeedback.lightImpact();
    _timer?.cancel();
    _timer = null;
    _isTimerRunning = false;
    _remainingSeconds = activePreset.minutes * 60;
    notifyListeners();
  }

  void _completeSession() {
    _timer?.cancel();
    _timer = null;
    _isTimerRunning = false;
    _focusMinutesToday += activePreset.minutes;
    _weeklyFocusMinutes[_weeklyFocusMinutes.length - 1] = _focusMinutesToday;
    HapticFeedback.heavyImpact();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
