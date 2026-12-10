import 'package:flutter/cupertino.dart';

import '../theme/kanso_theme.dart';

class KansoCard extends StatefulWidget {
  const KansoCard({
    super.key,
    required this.palette,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(18),
    this.radius = 20,
    this.backgroundColor,
  });

  final KansoPalette palette;
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? backgroundColor;

  @override
  State<KansoCard> createState() => _KansoCardState();
}

class _KansoCardState extends State<KansoCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final container = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? widget.palette.surface,
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(
          color: widget.palette.hairline,
          width: 1,
        ),
      ),
      child: widget.child,
    );

    if (widget.onTap == null) return container;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: container,
      ),
    );
  }
}

class KansoSectionHeader extends StatelessWidget {
  const KansoSectionHeader({
    super.key,
    required this.palette,
    required this.label,
    this.trailing,
  });

  final KansoPalette palette;
  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label.toUpperCase(),
          style: KansoTypography.microLabel(palette),
        ),
        ?trailing,
      ],
    );
  }
}
