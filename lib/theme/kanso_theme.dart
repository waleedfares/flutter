import 'package:flutter/cupertino.dart';

/// Editorial, non-neon color tokens for Kanso.
/// Inspired by warm paper, natural stone, and Dieter Rams minimalism.
@immutable
class KansoPalette {
  const KansoPalette({
    required this.isDark,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.ink,
    required this.inkMuted,
    required this.inkSubtle,
    required this.hairline,
    required this.sage,
    required this.terracotta,
    required this.slate,
    required this.ochre,
  });

  final bool isDark;
  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color ink;
  final Color inkMuted;
  final Color inkSubtle;
  final Color hairline;
  final Color sage;
  final Color terracotta;
  final Color slate;
  final Color ochre;

  static const light = KansoPalette(
    isDark: false,
    background: Color(0xFFF7F5F0),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFEFECE5),
    ink: Color(0xFF181816),
    inkMuted: Color(0xFF6E6C66),
    inkSubtle: Color(0xFF9D9A92),
    hairline: Color(0xFFE4E0D8),
    sage: Color(0xFF5B7058),
    terracotta: Color(0xFFB86B52),
    slate: Color(0xFF4E5F73),
    ochre: Color(0xFFA38246),
  );

  static const dark = KansoPalette(
    isDark: true,
    background: Color(0xFF121211),
    surface: Color(0xFF1B1B19),
    surfaceMuted: Color(0xFF252522),
    ink: Color(0xFFF2EFE9),
    inkMuted: Color(0xFF9E9B93),
    inkSubtle: Color(0xFF6A6861),
    hairline: Color(0xFF2C2B28),
    sage: Color(0xFF7A9176),
    terracotta: Color(0xFFC88068),
    slate: Color(0xFF728599),
    ochre: Color(0xFFBFA065),
  );

  Color toneColor(RitualTone tone) {
    return switch (tone) {
      RitualTone.sage => sage,
      RitualTone.terracotta => terracotta,
      RitualTone.slate => slate,
      RitualTone.ochre => ochre,
    };
  }
}

enum RitualTone {
  sage('Sage'),
  terracotta('Clay'),
  slate('Slate'),
  ochre('Ochre');

  const RitualTone(this.label);
  final String label;
}

class KansoTypography {
  const KansoTypography._();

  static TextStyle display(KansoPalette p) => TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.9,
        height: 1.12,
        color: p.ink,
      );

  static TextStyle title(KansoPalette p) => TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.4,
        height: 1.25,
        color: p.ink,
      );

  static TextStyle body(KansoPalette p) => TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.15,
        height: 1.45,
        color: p.ink,
      );

  static TextStyle bodyMedium(KansoPalette p) => TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.15,
        height: 1.4,
        color: p.ink,
      );

  static TextStyle caption(KansoPalette p) => TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.05,
        height: 1.35,
        color: p.inkMuted,
      );

  static TextStyle microLabel(KansoPalette p) => TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.1,
        height: 1.2,
        color: p.inkMuted,
      );

  static TextStyle timer(KansoPalette p) => TextStyle(
        fontSize: 52,
        fontWeight: FontWeight.w300,
        letterSpacing: -1.5,
        height: 1.0,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: p.ink,
      );
}
