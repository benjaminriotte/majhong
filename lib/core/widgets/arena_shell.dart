import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class ArenaShell extends StatelessWidget {
  const ArenaShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF102317), Color(0xFF173222), Color(0xFF0C1710)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _ArenaBackgroundPainter()),
          ),
          Positioned.fill(
            child: SafeArea(child: SizedBox.expand(child: child)),
          ),
        ],
      ),
    );
  }
}

class FrostCard extends StatelessWidget {
  const FrostCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 26,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.panelStrong.withValues(alpha: 0.9),
            AppTheme.panel.withValues(alpha: 0.84),
          ],
        ),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 26,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: AppTheme.gold.withValues(alpha: 0.03),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ArenaBackgroundPainter extends CustomPainter {
  const _ArenaBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF173022), Color(0xFF0D1B13)],
        ).createShader(rect),
    );

    final grainDark = Paint()
      ..color = const Color(0x22070E09)
      ..strokeWidth = 1.0;
    final grainWarm = Paint()
      ..color = const Color(0x181E3A2A)
      ..strokeWidth = 1.0;
    final grainLight = Paint()
      ..color = const Color(0x143F6B53)
      ..strokeWidth = 1.0;

    for (var i = 0; i < 88; i++) {
      final y = size.height * (i / 88);
      final wave = math.sin(i * 0.72) * 8;
      final paint = i.isEven ? grainDark : grainWarm;
      canvas.drawLine(
        Offset(-20, y + wave),
        Offset(size.width + 20, y + math.sin(i * 0.41) * 10),
        paint,
      );
    }

    for (var i = 0; i < 16; i++) {
      final y = size.height * ((i + 0.4) / 16);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y + math.sin(i * 1.3) * 6),
        grainLight,
      );
    }

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.2),
          radius: 1.1,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.18)],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
