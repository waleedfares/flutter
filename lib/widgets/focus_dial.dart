import 'dart:math' as math;

import 'package:flutter/cupertino.dart';

import '../theme/kanso_theme.dart';

class FocusDial extends StatefulWidget {
  const FocusDial({
    super.key,
    required this.palette,
    required this.progress,
    required this.isRunning,
    required this.timeText,
    required this.subtitle,
  });

  final KansoPalette palette;
  final double progress;
  final bool isRunning;
  final String timeText;
  final String subtitle;

  @override
  State<FocusDial> createState() => _FocusDialState();
}

class _FocusDialState extends State<FocusDial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 268,
      height: 268,
      child: AnimatedBuilder(
        animation: _breathController,
        builder: (context, child) {
          final breath = widget.isRunning ? _breathController.value : 0.0;
          return CustomPaint(
            painter: _FocusDialPainter(
              palette: widget.palette,
              progress: widget.progress,
              breath: breath,
              isRunning: widget.isRunning,
            ),
            child: child,
          );
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.timeText,
                style: KansoTypography.timer(widget.palette),
              ),
              const SizedBox(height: 8),
              Text(
                widget.subtitle.toUpperCase(),
                style: KansoTypography.microLabel(widget.palette).copyWith(
                  color: widget.isRunning
                      ? widget.palette.sage
                      : widget.palette.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FocusDialPainter extends CustomPainter {
  _FocusDialPainter({
    required this.palette,
    required this.progress,
    required this.breath,
    required this.isRunning,
  });

  final KansoPalette palette;
  final double progress;
  final double breath;
  final bool isRunning;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2 - 8;

    // Subtle breathing halo when active
    if (isRunning) {
      final haloPaint = Paint()
        ..color = palette.sage.withValues(alpha: 0.05 + breath * 0.05)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, outerRadius - 12 + breath * 6, haloPaint);
    }

    // 60 precision hairline tick marks (Dieter Rams / Braun watch dial)
    final tickPaint = Paint()..strokeCap = StrokeCap.round;
    for (var i = 0; i < 60; i++) {
      final angle = -math.pi / 2 + (i * 2 * math.pi / 60);
      final isMajor = i % 5 == 0;
      final tickLength = isMajor ? 8.0 : 4.0;
      tickPaint
        ..color = isMajor ? palette.inkSubtle : palette.hairline
        ..strokeWidth = isMajor ? 1.5 : 1.0;

      final p1 = Offset(
        center.dx + (outerRadius - tickLength) * math.cos(angle),
        center.dy + (outerRadius - tickLength) * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + outerRadius * math.cos(angle),
        center.dy + outerRadius * math.sin(angle),
      );
      canvas.drawLine(p1, p2, tickPaint);
    }

    // Track ring
    final ringRadius = outerRadius - 20;
    final trackPaint = Paint()
      ..color = palette.hairline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    canvas.drawCircle(center, ringRadius, trackPaint);

    // Progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = isRunning ? palette.sage : palette.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: ringRadius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_FocusDialPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.breath != breath ||
        oldDelegate.isRunning != isRunning ||
        oldDelegate.palette != palette;
  }
}
