import 'dart:math' as math;

import 'package:flutter/cupertino.dart';

import '../theme/kanso_theme.dart';

class WeeklyRhythmChart extends StatelessWidget {
  const WeeklyRhythmChart({
    super.key,
    required this.palette,
    required this.minutes,
  });

  final KansoPalette palette;
  final List<int> minutes;

  static const _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final maxVal = minutes.isEmpty ? 60 : math.max(60, minutes.reduce(math.max));

    return Column(
      children: [
        SizedBox(
          height: 120,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(minutes.length, (i) {
              final value = minutes[i];
              final ratio = (value / maxVal).clamp(0.08, 1.0);
              final isToday = i == minutes.length - 1;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${value}m',
                        style: KansoTypography.caption(palette).copyWith(
                          fontSize: 11,
                          color: isToday ? palette.ink : palette.inkSubtle,
                          fontWeight:
                              isToday ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FractionallySizedBox(
                            heightFactor: ratio,
                            widthFactor: 0.62,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOutCubic,
                              decoration: BoxDecoration(
                                color: isToday
                                    ? palette.sage
                                    : palette.surfaceMuted,
                                borderRadius: BorderRadius.circular(8),
                                border: isToday
                                    ? null
                                    : Border.all(
                                        color: palette.hairline,
                                        width: 1,
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: List.generate(_days.length, (i) {
            final isToday = i == _days.length - 1;
            return Expanded(
              child: Center(
                child: Text(
                  _days[i],
                  style: KansoTypography.microLabel(palette).copyWith(
                    color: isToday ? palette.ink : palette.inkSubtle,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
