import 'package:flutter/cupertino.dart';

import '../state/kanso_controller.dart';
import '../theme/kanso_theme.dart';
import '../widgets/kanso_card.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({
    super.key,
    required this.controller,
  });

  final KansoController controller;

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _formattedDate() {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  void _showAddIntentionSheet(BuildContext context) {
    final p = controller.palette;
    final textController = TextEditingController();
    var selectedTone = RitualTone.sage;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
          return Container(
            padding: EdgeInsets.fromLTRB(24, 20, 24, 28 + bottomInset),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
              border: Border(top: BorderSide(color: p.hairline)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NEW INTENTION', style: KansoTypography.microLabel(p)),
                  const SizedBox(height: 12),
                  CupertinoTextField(
                    controller: textController,
                    autofocus: true,
                    placeholder: 'What matters most today?',
                    placeholderStyle: KansoTypography.body(p)
                        .copyWith(color: p.inkSubtle),
                    style: KansoTypography.body(p),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: p.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: p.hairline),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text('Tone', style: KansoTypography.caption(p)),
                      const SizedBox(width: 12),
                      ...RitualTone.values.map((tone) {
                        final isSelected = tone == selectedTone;
                        final color = p.toneColor(tone);
                        return GestureDetector(
                          onTap: () => setModalState(() => selectedTone = tone),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.22),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? color : p.hairline,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton(
                      color: p.ink,
                      borderRadius: BorderRadius.circular(14),
                      onPressed: () {
                        if (controller.addIntention(
                          textController.text,
                          selectedTone,
                        )) {
                          Navigator.of(ctx).pop();
                        }
                      },
                      child: Text(
                        'Add Intention',
                        style: KansoTypography.bodyMedium(p)
                            .copyWith(color: p.background),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showEditReflectionSheet(BuildContext context) {
    final p = controller.palette;
    final current = controller.reflections.isNotEmpty
        ? controller.reflections.first.text
        : '';
    final textController = TextEditingController(text: current);

    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) {
        final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
        return Container(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 28 + bottomInset),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
            border: Border(top: BorderSide(color: p.hairline)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('QUIET REFLECTION', style: KansoTypography.microLabel(p)),
                const SizedBox(height: 6),
                Text(
                  'What deserves your quietest attention today?',
                  style: KansoTypography.caption(p),
                ),
                const SizedBox(height: 14),
                CupertinoTextField(
                  controller: textController,
                  autofocus: true,
                  maxLines: 3,
                  placeholder: 'Write one honest sentence...',
                  placeholderStyle:
                      KansoTypography.body(p).copyWith(color: p.inkSubtle),
                  style: KansoTypography.body(p),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: p.background,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.hairline),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: p.ink,
                    borderRadius: BorderRadius.circular(14),
                    onPressed: () {
                      controller.updateTodayReflection(textController.text);
                      Navigator.of(ctx).pop();
                    },
                    child: Text(
                      'Save Note',
                      style: KansoTypography.bodyMedium(p)
                          .copyWith(color: p.background),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = controller.palette;
    final intentions = controller.intentions;
    final rituals = controller.rituals;
    final todayReflection = controller.reflections.isNotEmpty
        ? controller.reflections.first
        : null;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formattedDate().toUpperCase(),
                        style: KansoTypography.microLabel(p),
                      ),
                      GestureDetector(
                        onTap: controller.toggleTheme,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: p.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: p.hairline),
                          ),
                          child: Icon(
                            p.isDark
                                ? CupertinoIcons.sun_max
                                : CupertinoIcons.moon,
                            size: 16,
                            color: p.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(_greeting(), style: KansoTypography.display(p)),
                  const SizedBox(height: 22),

                  // Daily Calm Progress Card
                  KansoCard(
                    palette: p,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Daily Cadence',
                              style: KansoTypography.bodyMedium(p),
                            ),
                            Text(
                              '${controller.completedCount} of ${controller.totalDailyCount} complete',
                              style: KansoTypography.caption(p),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Container(
                            height: 5,
                            width: double.infinity,
                            color: p.surfaceMuted,
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: controller.dailyCompletionRatio
                                  .clamp(0.0, 1.0),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeOutCubic,
                                decoration: BoxDecoration(
                                  color: p.sage,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Essential Three Intentions
                  KansoSectionHeader(
                    palette: p,
                    label: 'Essential Three',
                    trailing: intentions.length < 3
                        ? GestureDetector(
                            onTap: () => _showAddIntentionSheet(context),
                            child: Text(
                              '+ Add',
                              style: KansoTypography.caption(p).copyWith(
                                color: p.ink,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : Text(
                            '3 / 3',
                            style: KansoTypography.caption(p)
                                .copyWith(color: p.inkSubtle),
                          ),
                  ),
                  const SizedBox(height: 12),
                  KansoCard(
                    palette: p,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: intentions.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.all(18),
                            child: Text(
                              'Keep today uncluttered. Add up to three intentions.',
                              style: KansoTypography.caption(p),
                            ),
                          )
                        : Column(
                            children: List.generate(intentions.length, (i) {
                              final item = intentions[i];
                              final toneColor = p.toneColor(item.tone);
                              return Column(
                                children: [
                                  Dismissible(
                                    key: ValueKey(item.id),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (_) =>
                                        controller.removeIntention(item.id),
                                    background: Container(
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 20),
                                      color: p.terracotta.withValues(alpha: 0.12),
                                      child: Icon(
                                        CupertinoIcons.delete,
                                        size: 18,
                                        color: p.terracotta,
                                      ),
                                    ),
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () =>
                                          controller.toggleIntention(item.id),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 14,
                                        ),
                                        child: Row(
                                          children: [
                                            AnimatedContainer(
                                              duration: const Duration(
                                                milliseconds: 200,
                                              ),
                                              width: 22,
                                              height: 22,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: item.isCompleted
                                                    ? toneColor
                                                    : const Color(0x00000000),
                                                border: Border.all(
                                                  color: item.isCompleted
                                                      ? toneColor
                                                      : p.inkSubtle,
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: item.isCompleted
                                                  ? Icon(
                                                      CupertinoIcons.checkmark,
                                                      size: 13,
                                                      color: p.surface,
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Text(
                                                item.title,
                                                style: KansoTypography.body(p)
                                                    .copyWith(
                                                  color: item.isCompleted
                                                      ? p.inkSubtle
                                                      : p.ink,
                                                  decoration: item.isCompleted
                                                      ? TextDecoration
                                                          .lineThrough
                                                      : null,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (i < intentions.length - 1)
                                    Container(
                                      height: 1,
                                      margin: const EdgeInsets.only(left: 54),
                                      color: p.hairline,
                                    ),
                                ],
                              );
                            }),
                          ),
                  ),
                  const SizedBox(height: 28),

                  // Daily Rituals
                  KansoSectionHeader(
                    palette: p,
                    label: 'Daily Rituals',
                  ),
                  const SizedBox(height: 12),
                  ...rituals.map((ritual) {
                    final toneColor = p.toneColor(ritual.tone);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: KansoCard(
                        palette: p,
                        onTap: () => controller.toggleRitual(ritual.id),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: ritual.completedToday
                                    ? toneColor
                                    : p.surfaceMuted,
                                border: Border.all(
                                  color: ritual.completedToday
                                      ? toneColor
                                      : p.hairline,
                                ),
                              ),
                              child: ritual.completedToday
                                  ? Icon(
                                      CupertinoIcons.checkmark,
                                      size: 14,
                                      color: p.surface,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ritual.title,
                                    style: KansoTypography.bodyMedium(p),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    ritual.subtitle,
                                    style: KansoTypography.caption(p),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${ritual.streak}d',
                                  style: KansoTypography.caption(p).copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: p.ink,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: ritual.weekHistory.map((done) {
                                    return Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.only(left: 3),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: done ? toneColor : p.hairline,
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 18),

                  // Quiet Reflection
                  KansoSectionHeader(
                    palette: p,
                    label: 'Quiet Note',
                    trailing: GestureDetector(
                      onTap: () => _showEditReflectionSheet(context),
                      child: Text(
                        'Edit',
                        style: KansoTypography.caption(p).copyWith(
                          color: p.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  KansoCard(
                    palette: p,
                    backgroundColor: p.surfaceMuted.withValues(alpha: 0.55),
                    onTap: () => _showEditReflectionSheet(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todayReflection?.prompt ??
                              'What deserves your quietest attention today?',
                          style: KansoTypography.caption(p),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          todayReflection?.text ?? 'Tap to write a note...',
                          style: KansoTypography.body(p).copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 110),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
