import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../models/arena_scene_theme.dart';

class ArenaShell extends StatelessWidget {
  const ArenaShell({
    super.key,
    required this.child,
    this.sceneTheme = defaultSceneTheme,
  });

  final Widget child;
  final ArenaSceneTheme sceneTheme;

  static const defaultSceneTheme = ArenaSceneTheme(
    backgroundTop: Color(0xFF102317),
    backgroundMid: Color(0xFF173222),
    backgroundBottom: Color(0xFF0C1710),
    glow: Color(0x665D8F73),
    highlight: Color(0x334A7D63),
    motif: ArenaSceneMotif.leaves,
    atmosphereLabel: 'Zen premium',
  );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            sceneTheme.backgroundTop,
            sceneTheme.backgroundMid,
            sceneTheme.backgroundBottom,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _ArenaBackgroundPainter(sceneTheme)),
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
    this.gradientColors,
    this.borderColor,
    this.glowColor,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final List<Color>? gradientColors;
  final Color? borderColor;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              gradientColors ??
              [
                AppTheme.panelStrong.withValues(alpha: 0.9),
                AppTheme.panel.withValues(alpha: 0.84),
              ],
        ),
        border: Border.all(
          color: borderColor ?? AppTheme.gold.withValues(alpha: 0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 26,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: (glowColor ?? AppTheme.gold).withValues(alpha: 0.03),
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
  const _ArenaBackgroundPainter(this.sceneTheme);

  final ArenaSceneTheme sceneTheme;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [sceneTheme.backgroundMid, sceneTheme.backgroundBottom],
        ).createShader(rect),
    );

    _paintAmbientGlow(canvas, rect);
    _paintMotif(canvas, size);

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

  void _paintAmbientGlow(Canvas canvas, Rect rect) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.55),
          radius: 1.1,
          colors: [
            sceneTheme.glow.withValues(alpha: 0.42),
            Colors.transparent,
          ],
        ).createShader(rect),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.85, -0.25),
          radius: 0.9,
          colors: [
            sceneTheme.highlight.withValues(alpha: 0.28),
            Colors.transparent,
          ],
        ).createShader(rect),
    );
  }

  void _paintMotif(Canvas canvas, Size size) {
    switch (sceneTheme.motif) {
      case ArenaSceneMotif.leaves:
        _paintLeaves(canvas, size);
      case ArenaSceneMotif.temple:
        _paintTemple(canvas, size);
      case ArenaSceneMotif.beast:
        _paintBeast(canvas, size);
      case ArenaSceneMotif.imperial:
        _paintImperial(canvas, size);
      case ArenaSceneMotif.mystic:
        _paintMystic(canvas, size);
      case ArenaSceneMotif.elemental:
        _paintElemental(canvas, size);
      case ArenaSceneMotif.geometric:
        _paintGeometric(canvas, size);
      case ArenaSceneMotif.cosmic:
        _paintCosmic(canvas, size);
      case ArenaSceneMotif.seasonal:
        _paintSeasonal(canvas, size);
      case ArenaSceneMotif.futuristic:
        _paintFuturistic(canvas, size);
    }
  }

  void _paintLeaves(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.14)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < 18; i++) {
      final x = size.width * ((i + 1) / 19);
      final y = size.height * (0.08 + ((i % 6) * 0.09));
      final rect = Rect.fromCenter(center: Offset(x, y), width: 46, height: 16);
      canvas.drawArc(rect, -1.4, 2.8, false, stroke);
    }
  }

  void _paintTemple(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (var i = 0; i < 7; i++) {
      final inset = 18.0 + (i * 16);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(inset, 42 + (i * 10), size.width - (inset * 2), 80),
        const Radius.circular(18),
      );
      canvas.drawRRect(rect, paint);
    }
  }

  void _paintBeast(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.08, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.12,
        size.width * 0.52,
        size.height * 0.25,
      )
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.38,
        size.width * 0.9,
        size.height * 0.22,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = sceneTheme.highlight.withValues(alpha: 0.14)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );
  }

  void _paintImperial(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.12)
      ..strokeWidth = 1;
    for (var i = 0; i < 9; i++) {
      final y = 40 + (i * 18.0);
      canvas.drawLine(Offset(30, y), Offset(size.width - 30, y), paint);
    }
    for (var i = 0; i < 5; i++) {
      final x = 50 + (i * ((size.width - 100) / 4));
      canvas.drawLine(Offset(x, 30), Offset(x, 150), paint);
    }
  }

  void _paintMystic(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(size.width * 0.5, 70 + (i * 22)),
        26 + (i * 18),
        paint,
      );
    }
  }

  void _paintElemental(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.13)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < 8; i++) {
      final y = 36 + (i * 22.0);
      canvas.drawLine(
        Offset(0, y + math.sin(i * 0.9) * 8),
        Offset(size.width, y + math.cos(i * 0.7) * 10),
        paint,
      );
    }
  }

  void _paintGeometric(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.13)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final center = Offset(size.width * 0.5, 86);
    for (var i = 1; i <= 4; i++) {
      canvas.drawCircle(center, i * 18, paint);
    }
    canvas.drawLine(
      Offset(center.dx - 90, center.dy),
      Offset(center.dx + 90, center.dy),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - 60),
      Offset(center.dx, center.dy + 60),
      paint,
    );
  }

  void _paintCosmic(Canvas canvas, Size size) {
    final star = Paint()..color = sceneTheme.highlight.withValues(alpha: 0.22);
    for (var i = 0; i < 26; i++) {
      final x = ((i * 37) % 100) / 100 * size.width;
      final y = (28 + ((i * 29) % 110)).toDouble();
      canvas.drawCircle(Offset(x, y), i % 3 == 0 ? 1.6 : 1, star);
    }
    final ringPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.72, 84),
        width: 140,
        height: 42,
      ),
      ringPaint,
    );
  }

  void _paintSeasonal(Canvas canvas, Size size) {
    final paint = Paint()..color = sceneTheme.highlight.withValues(alpha: 0.16);
    for (var i = 0; i < 20; i++) {
      final x = ((i * 23) % 100) / 100 * size.width;
      final y = 24 + ((i * 19) % 120).toDouble();
      canvas.drawCircle(Offset(x, y), 1.5 + ((i % 4) * 0.3), paint);
    }
  }

  void _paintFuturistic(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.14)
      ..strokeWidth = 1;
    for (var i = 0; i < 10; i++) {
      final y = 28 + (i * 16.0);
      canvas.drawLine(Offset(24, y), Offset(size.width - 24, y), paint);
    }
    for (var i = 0; i < 6; i++) {
      final x = 24 + (i * ((size.width - 48) / 5));
      canvas.drawLine(Offset(x, 22), Offset(x, 160), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
