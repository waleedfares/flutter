import 'package:flutter/cupertino.dart';

import '../state/kanso_controller.dart';
import '../theme/kanso_theme.dart';
import '../widgets/kanso_card.dart';
import '../widgets/weekly_rhythm_chart.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({
    super.key,
    required this.controller,
  });

  final KansoController controller;

  @override
  Widget build(BuildContext context) {
    final p = controller.palette;
    final consistencyPct = (controller.weeklyRitualConsistency * 100).round();
    final totalWeekMins = controller.weeklyFocusMinutes.fold<int>(
      0,
      (sum, m) => sum + m,
    );

    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('WEEKLY RHYTHM', style: KansoTypography.microLabel(p)),
                  const SizedBox(height: 6),
                  Text('Quiet Progress', style: KansoTypography.display(p)),
                  const SizedBox(height: 22),

                  // Weekly Focus Bar Chart
                  KansoCard(
                    palette: p,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Focus Minutes',
                              style: KansoTypography.bodyMedium(p),
                            ),
                            Text(
                              '${totalWeekMins}m total',
                              style: KansoTypography.caption(p),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        WeeklyRhythmChart(
                          palette: p,
                          minutes: controller.weeklyFocusMinutes,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Two-column Summary Metrics
                  Row(
                    children: [
                      Expanded(
                        child: KansoCard(
                          palette: p,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'BEST STREAK',
                                style: KansoTypography.microLabel(p),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '${controller.bestStreak} days',
                                style: KansoTypography.title(p),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Unbroken ritual',
                                style: KansoTypography.caption(p),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: KansoCard(
                          palette: p,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CONSISTENCY',
                                style: KansoTypography.microLabel(p),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '$consistencyPct%',
                                style: KansoTypography.title(p),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Past 7 days',
                                style: KansoTypography.caption(p),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),

                  // Recent Reflections
                  KansoSectionHeader(
                    palette: p,
                    label: 'Recent Notes',
                  ),
                  const SizedBox(height: 12),
                  ...controller.reflections.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: KansoCard(
                        palette: p,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.dateLabel.toUpperCase(),
                              style: KansoTypography.microLabel(p),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              entry.text,
                              style: KansoTypography.body(p),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Appearance Toggle
                  KansoSectionHeader(
                    palette: p,
                    label: 'Appearance',
                  ),
                  const SizedBox(height: 12),
                  KansoCard(
                    palette: p,
                    onTap: controller.toggleTheme,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.isDark ? 'Deep Charcoal' : 'Warm Paper',
                              style: KansoTypography.bodyMedium(p),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Tap to switch editorial surface',
                              style: KansoTypography.caption(p),
                            ),
                          ],
                        ),
                        CupertinoSwitch(
                          value: p.isDark,
                          activeTrackColor: p.sage,
                          onChanged: (_) => controller.toggleTheme(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
