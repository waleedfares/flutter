import 'package:flutter/cupertino.dart';

import '../state/kanso_controller.dart';
import '../theme/kanso_theme.dart';
import '../widgets/focus_dial.dart';
import '../widgets/kanso_card.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({
    super.key,
    required this.controller,
  });

  final KansoController controller;

  String _formatClock(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final p = controller.palette;
    final presets = controller.presets;

    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DEEP FOCUS',
                                style: KansoTypography.microLabel(p),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Single-Tasking',
                                style: KansoTypography.title(p),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: p.surface,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: p.hairline),
                            ),
                            child: Text(
                              '${controller.focusMinutesToday}m today',
                              style: KansoTypography.caption(p).copyWith(
                                color: p.ink,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const SizedBox(height: 16),

                      // Precision Dieter-Rams-inspired dial
                      FocusDial(
                        palette: p,
                        progress: controller.timerProgress,
                        isRunning: controller.isTimerRunning,
                        timeText: _formatClock(controller.remainingSeconds),
                        subtitle: controller.isTimerRunning
                            ? 'In session · ${controller.activePreset.subtitle}'
                            : controller.activePreset.subtitle,
                      ),
                      const SizedBox(height: 28),

                      // Duration Presets
                      KansoCard(
                        palette: p,
                        padding: const EdgeInsets.all(5),
                        radius: 18,
                        child: Row(
                          children: List.generate(presets.length, (i) {
                            final preset = presets[i];
                            final isSelected =
                                i == controller.selectedPresetIndex;
                            return Expanded(
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => controller.selectPreset(i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  curve: Curves.easeOutCubic,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? p.surfaceMuted
                                        : const Color(0x00000000),
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        preset.label,
                                        style: KansoTypography.bodyMedium(p)
                                            .copyWith(
                                          color:
                                              isSelected ? p.ink : p.inkMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        preset.subtitle,
                                        style:
                                            KansoTypography.caption(p).copyWith(
                                          fontSize: 11,
                                          color: isSelected
                                              ? p.inkMuted
                                              : p.inkSubtle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Spacer(),

                      // Controls
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: controller.resetTimer,
                            child: Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: p.surface,
                                shape: BoxShape.circle,
                                border: Border.all(color: p.hairline),
                              ),
                              child: Icon(
                                CupertinoIcons.arrow_counterclockwise,
                                size: 20,
                                color: p.inkMuted,
                              ),
                            ),
                          ),
                          const SizedBox(width: 18),
                          GestureDetector(
                            onTap: controller.toggleTimer,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              height: 56,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 36,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    controller.isTimerRunning ? p.sage : p.ink,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    controller.isTimerRunning
                                        ? CupertinoIcons.pause_fill
                                        : CupertinoIcons.play_fill,
                                    size: 18,
                                    color: p.background,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    controller.isTimerRunning
                                        ? 'Pause'
                                        : 'Begin',
                                    style: KansoTypography.bodyMedium(p)
                                        .copyWith(
                                      color: p.background,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
