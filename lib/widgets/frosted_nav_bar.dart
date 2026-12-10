import 'dart:ui';

import 'package:flutter/cupertino.dart';

import '../theme/kanso_theme.dart';

class FrostedNavBar extends StatelessWidget {
  const FrostedNavBar({
    super.key,
    required this.palette,
    required this.selectedIndex,
    required this.onSelect,
  });

  final KansoPalette palette;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  static const _items = [
    (icon: CupertinoIcons.sun_max, label: 'Today'),
    (icon: CupertinoIcons.circle_grid_hex, label: 'Focus'),
    (icon: CupertinoIcons.chart_bar, label: 'Rhythm'),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(28, 0, 28, bottomPadding > 0 ? bottomPadding : 18),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 60,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: palette.surface.withValues(alpha: 0.84),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: palette.hairline, width: 1),
            ),
            child: Row(
              children: List.generate(_items.length, (index) {
                final item = _items[index];
                final isSelected = index == selectedIndex;

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelect(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? palette.surfaceMuted
                            : const Color(0x00000000),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            item.icon,
                            size: 18,
                            color: isSelected ? palette.ink : palette.inkMuted,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.label,
                            style: KansoTypography.caption(palette).copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color:
                                  isSelected ? palette.ink : palette.inkMuted,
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
        ),
      ),
    );
  }
}
