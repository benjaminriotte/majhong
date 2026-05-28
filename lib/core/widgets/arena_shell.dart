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
    _paintSoftDepth(canvas, size);
    _paintAtmosphericTexture(canvas, size);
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

  void _paintSoftDepth(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final topMist = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: 0.045),
          sceneTheme.highlight.withValues(alpha: 0.025),
          Colors.transparent,
        ],
        stops: const [0, 0.22, 0.62],
      ).createShader(rect);
    canvas.drawRect(rect, topMist);

    final bokeh = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < 10; i++) {
      final center = Offset(
        size.width * (0.08 + (((i * 19) % 85) / 100)),
        size.height * (0.16 + (((i * 23) % 70) / 100)),
      );
      final radius = 34.0 + ((i % 4) * 18);
      bokeh.shader = RadialGradient(
        colors: [sceneTheme.glow.withValues(alpha: 0.075), Colors.transparent],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, bokeh);
    }

    final horizonPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Colors.transparent,
          sceneTheme.highlight.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, size.height * 0.22, size.width, 80));
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.22, size.width, 80),
      horizonPaint,
    );
  }

  void _paintAtmosphericTexture(Canvas canvas, Size size) {
    final dotPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.055);
    final linePaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.035)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 42; i++) {
      final x = ((i * 47) % 101) / 101 * size.width;
      final y = ((i * 73) % 137) / 137 * size.height;
      final radius = 0.8 + ((i % 5) * 0.18);
      canvas.drawCircle(Offset(x, y), radius, dotPaint);
    }

    for (var i = 0; i < 7; i++) {
      final y = size.height * (0.12 + (i * 0.12));
      final path = Path()
        ..moveTo(-20, y)
        ..cubicTo(
          size.width * 0.24,
          y - 18,
          size.width * 0.62,
          y + 22,
          size.width + 20,
          y - 6,
        );
      canvas.drawPath(path, linePaint);
    }
  }

  void _paintAmbientGlow(Canvas canvas, Rect rect) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.55),
          radius: 1.1,
          colors: [sceneTheme.glow.withValues(alpha: 0.42), Colors.transparent],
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
    final fill = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.055)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 18; i++) {
      final x = size.width * ((i + 1) / 19);
      final y = size.height * (0.08 + ((i % 6) * 0.09));
      final rect = Rect.fromCenter(center: Offset(x, y), width: 46, height: 16);
      canvas.drawArc(rect, -1.4, 2.8, false, stroke);
    }
    for (var i = 0; i < 9; i++) {
      final center = Offset(
        size.width * (((i * 17) % 93) / 93),
        size.height * (0.18 + (((i * 11) % 64) / 100)),
      );
      final path = Path()
        ..moveTo(center.dx, center.dy - 18)
        ..quadraticBezierTo(
          center.dx + 20,
          center.dy,
          center.dx,
          center.dy + 18,
        )
        ..quadraticBezierTo(
          center.dx - 18,
          center.dy,
          center.dx,
          center.dy - 18,
        );
      canvas.drawPath(path, fill);
      canvas.drawPath(path, stroke);
    }
    final waterPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.58 + (i * 0.07));
      final path = Path()
        ..moveTo(size.width * 0.08, y)
        ..cubicTo(
          size.width * 0.26,
          y - 10,
          size.width * 0.44,
          y + 10,
          size.width * 0.62,
          y,
        )
        ..cubicTo(
          size.width * 0.75,
          y - 8,
          size.width * 0.88,
          y + 8,
          size.width * 1.02,
          y - 2,
        );
      canvas.drawPath(path, waterPaint);
    }

    final lotusPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final lotusCenter = Offset(size.width * 0.72, size.height * 0.7);
    for (var i = 0; i < 8; i++) {
      final angle = (math.pi * 2 / 8) * i;
      canvas.save();
      canvas.translate(lotusCenter.dx, lotusCenter.dy);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(0, -22), width: 16, height: 42),
        lotusPaint,
      );
      canvas.restore();
    }
    final bambooPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (var stalk = 0; stalk < 4; stalk++) {
      final x = size.width * (0.1 + stalk * 0.035);
      canvas.drawLine(
        Offset(x, size.height * 0.18),
        Offset(x + 18, size.height * 0.54),
        bambooPaint,
      );
      for (var joint = 0; joint < 4; joint++) {
        final y = size.height * (0.22 + joint * 0.08);
        canvas.drawLine(Offset(x - 6, y), Offset(x + 14, y + 2), bambooPaint);
      }
    }
  }

  void _paintTemple(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.13)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final beamPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          sceneTheme.highlight.withValues(alpha: 0.18),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    for (var i = 0; i < 7; i++) {
      final inset = 18.0 + (i * 16);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(inset, 42 + (i * 10), size.width - (inset * 2), 80),
        const Radius.circular(18),
      );
      canvas.drawRRect(rect, paint);
    }
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.46, 0, size.width * 0.08, size.height),
      beamPaint,
    );
    for (var i = 0; i < 5; i++) {
      final x = size.width * (0.18 + (i * 0.16));
      canvas.drawLine(
        Offset(x, size.height * 0.11),
        Offset(x, size.height * 0.44),
        paint,
      );
      canvas.drawLine(
        Offset(x - 12, size.height * 0.11),
        Offset(x + 12, size.height * 0.11),
        paint,
      );
    }
    final stonePaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    final baseY = size.height * 0.72;
    for (var i = 0; i < 4; i++) {
      final width = size.width * (0.92 - (i * 0.13));
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(size.width * 0.5, baseY + (i * 22)),
            width: width,
            height: 18,
          ),
          const Radius.circular(999),
        ),
        stonePaint,
      );
    }

    final roofPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.105)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 3; i++) {
      final y = size.height * (0.24 + i * 0.16);
      final roof = Path()
        ..moveTo(size.width * 0.16, y + 28)
        ..quadraticBezierTo(size.width * 0.5, y - 10, size.width * 0.84, y + 28)
        ..lineTo(size.width * 0.76, y + 38)
        ..quadraticBezierTo(size.width * 0.5, y + 16, size.width * 0.24, y + 38)
        ..close();
      canvas.drawPath(roof, roofPaint);
    }
    final archPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final archRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.52),
      width: size.width * 0.42,
      height: size.height * 0.28,
    );
    canvas.drawArc(archRect, math.pi, math.pi, false, archPaint);
    canvas.drawLine(
      Offset(archRect.left, archRect.center.dy),
      Offset(archRect.left, archRect.bottom),
      archPaint,
    );
    canvas.drawLine(
      Offset(archRect.right, archRect.center.dy),
      Offset(archRect.right, archRect.bottom),
      archPaint,
    );
  }

  void _paintBeast(Canvas canvas, Size size) {
    final auraCenter = Offset(size.width * 0.58, size.height * 0.34);
    final auraPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              sceneTheme.glow.withValues(alpha: 0.22),
              sceneTheme.highlight.withValues(alpha: 0.055),
              Colors.transparent,
            ],
            stops: const [0, 0.38, 1],
          ).createShader(
            Rect.fromCircle(center: auraCenter, radius: size.width * 0.62),
          );
    canvas.drawOval(
      Rect.fromCenter(
        center: auraCenter,
        width: size.width * 0.92,
        height: size.height * 0.42,
      ),
      auraPaint,
    );

    final pearlCenter = Offset(size.width * 0.86, size.height * 0.2);
    canvas.drawCircle(
      pearlCenter,
      54,
      Paint()
        ..shader = RadialGradient(
          colors: [
            sceneTheme.highlight.withValues(alpha: 0.18),
            sceneTheme.glow.withValues(alpha: 0.08),
            Colors.transparent,
          ],
          stops: const [0, 0.36, 1],
        ).createShader(Rect.fromCircle(center: pearlCenter, radius: 54)),
    );
    canvas.drawCircle(
      pearlCenter,
      4.2,
      Paint()..color = sceneTheme.highlight.withValues(alpha: 0.48),
    );

    final cloudPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.31 + i * 0.035);
      final path = Path()
        ..moveTo(size.width * 0.58, y)
        ..cubicTo(
          size.width * 0.68,
          y - 12,
          size.width * 0.78,
          y + 10,
          size.width * 0.92,
          y - 4,
        );
      canvas.drawPath(path, cloudPaint);
    }

    final spiritBody = Path()
      ..moveTo(size.width * -0.06, size.height * 0.42)
      ..cubicTo(
        size.width * 0.14,
        size.height * 0.16,
        size.width * 0.38,
        size.height * 0.18,
        size.width * 0.52,
        size.height * 0.36,
      )
      ..cubicTo(
        size.width * 0.68,
        size.height * 0.57,
        size.width * 0.9,
        size.height * 0.46,
        size.width * 1.06,
        size.height * 0.2,
      );
    canvas.drawPath(
      spiritBody,
      Paint()
        ..color = sceneTheme.glow.withValues(alpha: 0.06)
        ..strokeWidth = 28
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      spiritBody,
      Paint()
        ..color = sceneTheme.highlight.withValues(alpha: 0.18)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    final headCenter = Offset(size.width * 0.78, size.height * 0.23);
    final headPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.095)
      ..style = PaintingStyle.fill;
    final headStroke = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    final head = Path()
      ..moveTo(headCenter.dx - 52, headCenter.dy + 18)
      ..cubicTo(
        headCenter.dx - 34,
        headCenter.dy - 28,
        headCenter.dx + 18,
        headCenter.dy - 36,
        headCenter.dx + 54,
        headCenter.dy - 8,
      )
      ..quadraticBezierTo(
        headCenter.dx + 75,
        headCenter.dy + 4,
        headCenter.dx + 48,
        headCenter.dy + 16,
      )
      ..quadraticBezierTo(
        headCenter.dx + 18,
        headCenter.dy + 34,
        headCenter.dx - 28,
        headCenter.dy + 30,
      )
      ..quadraticBezierTo(
        headCenter.dx - 48,
        headCenter.dy + 28,
        headCenter.dx - 52,
        headCenter.dy + 18,
      )
      ..close();
    canvas.drawPath(head, headPaint);
    canvas.drawPath(head, headStroke);

    final hornPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(headCenter.dx - 22, headCenter.dy - 24),
      Offset(headCenter.dx - 34, headCenter.dy - 58),
      hornPaint,
    );
    canvas.drawLine(
      Offset(headCenter.dx + 12, headCenter.dy - 26),
      Offset(headCenter.dx + 24, headCenter.dy - 58),
      hornPaint,
    );

    final eyeCenter = Offset(headCenter.dx + 24, headCenter.dy - 2);
    canvas.drawCircle(
      eyeCenter,
      12,
      Paint()
        ..shader = RadialGradient(
          colors: [sceneTheme.glow.withValues(alpha: 0.3), Colors.transparent],
        ).createShader(Rect.fromCircle(center: eyeCenter, radius: 12)),
    );
    canvas.drawCircle(
      eyeCenter,
      2.2,
      Paint()..color = sceneTheme.highlight.withValues(alpha: 0.82),
    );

    final brow = Path()
      ..moveTo(headCenter.dx + 4, headCenter.dy - 12)
      ..quadraticBezierTo(
        headCenter.dx + 22,
        headCenter.dy - 19,
        headCenter.dx + 42,
        headCenter.dy - 10,
      );
    canvas.drawPath(brow, headStroke);

    final whiskerPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final y = headCenter.dy + 8 + (i * 9);
      final path = Path()
        ..moveTo(headCenter.dx + 28, y)
        ..cubicTo(
          headCenter.dx + 4,
          y + 14,
          headCenter.dx - 26,
          y + 9,
          headCenter.dx - 62,
          y + 24,
        );
      canvas.drawPath(path, whiskerPaint);
    }

    final slashPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.2)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      final x = size.width * (0.1 + (i * 0.09));
      final y = size.height * (0.66 + ((i % 2) * 0.035));
      canvas.drawLine(Offset(x, y), Offset(x + 36, y - 62), slashPaint);
    }

    final scalePaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;
    for (var i = 0; i < 18; i++) {
      final t = i / 17;
      final x = size.width * (0.12 + (t * 0.58));
      final y = size.height * (0.38 + math.sin(t * math.pi * 2.1) * 0.085);
      canvas.drawArc(
        Rect.fromCenter(center: Offset(x, y), width: 16, height: 10),
        math.pi,
        math.pi,
        false,
        scalePaint,
      );
    }

    final tigerPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.105)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final tigerCenter = Offset(size.width * 0.18, size.height * 0.58);
    canvas.drawArc(
      Rect.fromCenter(center: tigerCenter, width: 118, height: 90),
      -2.7,
      4.2,
      false,
      tigerPaint,
    );
    for (var i = 0; i < 7; i++) {
      final x = tigerCenter.dx - 44 + (i * 14);
      final stripe = Path()
        ..moveTo(x, tigerCenter.dy - 34)
        ..quadraticBezierTo(
          x + 8,
          tigerCenter.dy - 12,
          x - 2,
          tigerCenter.dy + 8,
        );
      canvas.drawPath(stripe, tigerPaint);
    }
    for (final eye in [
      Offset(tigerCenter.dx - 22, tigerCenter.dy - 8),
      Offset(tigerCenter.dx + 22, tigerCenter.dy - 8),
    ]) {
      canvas.drawCircle(
        eye,
        3.2,
        Paint()..color = sceneTheme.glow.withValues(alpha: 0.24),
      );
    }

    final featherPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.11)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    final wingRoot = Offset(size.width * 0.74, size.height * 0.62);
    for (var i = 0; i < 7; i++) {
      final angle = -1.25 + (i * 0.18);
      final length = 82.0 - (i * 4);
      final tip =
          wingRoot + Offset(math.cos(angle) * length, math.sin(angle) * length);
      final feather = Path()
        ..moveTo(wingRoot.dx, wingRoot.dy)
        ..quadraticBezierTo(
          wingRoot.dx + (tip.dx - wingRoot.dx) * 0.48 + 22,
          wingRoot.dy + (tip.dy - wingRoot.dy) * 0.55,
          tip.dx,
          tip.dy,
        );
      canvas.drawPath(feather, featherPaint);
    }

    final pawPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.105)
      ..style = PaintingStyle.fill;
    for (final origin in [
      Offset(size.width * 0.18, size.height * 0.78),
      Offset(size.width * 0.82, size.height * 0.7),
    ]) {
      canvas.drawOval(
        Rect.fromCenter(center: origin, width: 20, height: 26),
        pawPaint,
      );
      for (var i = 0; i < 4; i++) {
        final angle = -0.9 + (i * 0.6);
        final toe =
            origin + Offset(math.cos(angle) * 18, -18 + math.sin(angle) * 5);
        canvas.drawCircle(toe, 5, pawPaint);
      }
    }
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
    final sealPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final center = Offset(size.width * 0.78, size.height * 0.18);
    canvas.drawCircle(center, 44, sealPaint);
    canvas.drawRect(
      Rect.fromCenter(center: center, width: 52, height: 52),
      sealPaint,
    );
    canvas.drawLine(
      Offset(center.dx - 22, center.dy),
      Offset(center.dx + 22, center.dy),
      sealPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - 22),
      Offset(center.dx, center.dy + 22),
      sealPaint,
    );
    final silkPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.07)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 5; i++) {
      final path = Path()
        ..moveTo(size.width * (0.08 + i * 0.18), 0)
        ..cubicTo(
          size.width * (0.14 + i * 0.18),
          size.height * 0.18,
          size.width * (0.04 + i * 0.18),
          size.height * 0.44,
          size.width * (0.12 + i * 0.18),
          size.height,
        )
        ..lineTo(size.width * (0.2 + i * 0.18), size.height)
        ..cubicTo(
          size.width * (0.12 + i * 0.18),
          size.height * 0.48,
          size.width * (0.22 + i * 0.18),
          size.height * 0.18,
          size.width * (0.16 + i * 0.18),
          0,
        )
        ..close();
      canvas.drawPath(path, silkPaint);
    }

    final fanPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final fanCenter = Offset(size.width * 0.22, size.height * 0.72);
    for (var i = 0; i <= 8; i++) {
      final angle = -math.pi * 0.85 + (i * math.pi * 0.09);
      final tip =
          fanCenter + Offset(math.cos(angle) * 108, math.sin(angle) * 108);
      canvas.drawLine(fanCenter, tip, fanPaint);
    }
    canvas.drawArc(
      Rect.fromCircle(center: fanCenter, radius: 108),
      -math.pi * 0.85,
      math.pi * 0.72,
      false,
      fanPaint,
    );
    final coinPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.13)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (var i = 0; i < 5; i++) {
      final center = Offset(
        size.width * (0.42 + (i % 3) * 0.08),
        size.height * (0.6 + (i ~/ 3) * 0.08),
      );
      canvas.drawCircle(center, 17, coinPaint);
      canvas.drawRect(
        Rect.fromCenter(center: center, width: 12, height: 12),
        coinPaint,
      );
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
    for (var i = 0; i < 12; i++) {
      final angle = (math.pi * 2 / 12) * i;
      final center = Offset(size.width * 0.5, 114);
      final start = center + Offset(math.cos(angle), math.sin(angle)) * 38;
      final end = center + Offset(math.cos(angle), math.sin(angle)) * 52;
      canvas.drawLine(start, end, paint);
    }
    final runePaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (var i = 0; i < 7; i++) {
      final x = size.width * (0.12 + (((i * 13) % 74) / 100));
      final y = size.height * (0.22 + (((i * 17) % 56) / 100));
      canvas.drawLine(Offset(x - 7, y), Offset(x + 7, y), runePaint);
      canvas.drawLine(Offset(x, y - 7), Offset(x, y + 7), runePaint);
      canvas.drawCircle(Offset(x, y), 10, runePaint);
    }

    final crystalPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          sceneTheme.highlight.withValues(alpha: 0.16),
          sceneTheme.glow.withValues(alpha: 0.055),
        ],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;
    final crystalStroke = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (final center in [
      Offset(size.width * 0.2, size.height * 0.7),
      Offset(size.width * 0.78, size.height * 0.62),
    ]) {
      final crystal = Path()
        ..moveTo(center.dx, center.dy - 42)
        ..lineTo(center.dx + 24, center.dy - 8)
        ..lineTo(center.dx + 10, center.dy + 38)
        ..lineTo(center.dx - 20, center.dy + 24)
        ..lineTo(center.dx - 26, center.dy - 12)
        ..close();
      canvas.drawPath(crystal, crystalPaint);
      canvas.drawPath(crystal, crystalStroke);
      canvas.drawLine(
        Offset(center.dx, center.dy - 42),
        Offset(center.dx, center.dy + 34),
        crystalStroke,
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
    final emberPaint = Paint()..color = sceneTheme.glow.withValues(alpha: 0.18);
    for (var i = 0; i < 22; i++) {
      final x = ((i * 31) % 100) / 100 * size.width;
      final y = size.height * (0.1 + (((i * 17) % 82) / 100));
      canvas.drawCircle(Offset(x, y), 1.2 + (i % 4), emberPaint);
    }
    final sweepPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Colors.transparent,
          sceneTheme.glow.withValues(alpha: 0.18),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    final sweepPath = Path()
      ..moveTo(-20, size.height * 0.72)
      ..cubicTo(
        size.width * 0.24,
        size.height * 0.55,
        size.width * 0.56,
        size.height * 0.86,
        size.width + 20,
        size.height * 0.62,
      )
      ..lineTo(size.width + 20, size.height * 0.72)
      ..cubicTo(
        size.width * 0.56,
        size.height * 0.92,
        size.width * 0.24,
        size.height * 0.64,
        -20,
        size.height * 0.82,
      )
      ..close();
    canvas.drawPath(sweepPath, sweepPaint);

    final symbolPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    final flameBase = Offset(size.width * 0.18, size.height * 0.62);
    final flame = Path()
      ..moveTo(flameBase.dx, flameBase.dy + 44)
      ..cubicTo(
        flameBase.dx - 34,
        flameBase.dy + 4,
        flameBase.dx + 24,
        flameBase.dy - 20,
        flameBase.dx,
        flameBase.dy - 58,
      )
      ..cubicTo(
        flameBase.dx + 48,
        flameBase.dy - 20,
        flameBase.dx + 38,
        flameBase.dy + 28,
        flameBase.dx,
        flameBase.dy + 44,
      );
    canvas.drawPath(flame, symbolPaint);
    final dropletCenter = Offset(size.width * 0.82, size.height * 0.68);
    final droplet = Path()
      ..moveTo(dropletCenter.dx, dropletCenter.dy - 54)
      ..cubicTo(
        dropletCenter.dx + 42,
        dropletCenter.dy - 8,
        dropletCenter.dx + 28,
        dropletCenter.dy + 44,
        dropletCenter.dx,
        dropletCenter.dy + 48,
      )
      ..cubicTo(
        dropletCenter.dx - 32,
        dropletCenter.dy + 42,
        dropletCenter.dx - 42,
        dropletCenter.dy - 8,
        dropletCenter.dx,
        dropletCenter.dy - 54,
      );
    canvas.drawPath(droplet, symbolPaint);
    for (var i = 0; i < 7; i++) {
      final center = Offset(
        size.width * (0.34 + i * 0.055),
        size.height * (0.72 + math.sin(i) * 0.025),
      );
      canvas.drawCircle(center, 9 + (i % 3) * 2, symbolPaint);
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
    for (var i = 0; i < 6; i++) {
      final angle = (math.pi / 3) * i;
      final a = center + Offset(math.cos(angle), math.sin(angle)) * 34;
      final b =
          center +
          Offset(math.cos(angle + math.pi / 3), math.sin(angle + math.pi / 3)) *
              34;
      canvas.drawLine(a, b, paint);
      canvas.drawLine(center, a, paint);
    }
    final tilePaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.055)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var row = 0; row < 5; row++) {
      for (var column = 0; column < 4; column++) {
        final x = size.width * (0.12 + column * 0.25);
        final y = size.height * (0.46 + row * 0.1);
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(math.pi / 4);
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: 34, height: 34),
          tilePaint,
        );
        canvas.restore();
      }
    }

    final mandalaCenter = Offset(size.width * 0.72, size.height * 0.34);
    final mandalaPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.05;
    for (var radius = 22.0; radius <= 94; radius += 18) {
      canvas.drawCircle(mandalaCenter, radius, mandalaPaint);
    }
    for (var i = 0; i < 16; i++) {
      final angle = (math.pi * 2 / 16) * i;
      final inner =
          mandalaCenter + Offset(math.cos(angle), math.sin(angle)) * 18;
      final outer =
          mandalaCenter + Offset(math.cos(angle), math.sin(angle)) * 96;
      canvas.drawLine(inner, outer, mandalaPaint);
      canvas.drawOval(
        Rect.fromCenter(
          center:
              mandalaCenter +
              Offset(
                    math.cos(angle + math.pi / 16),
                    math.sin(angle + math.pi / 16),
                  ) *
                  58,
          width: 12,
          height: 30,
        ),
        mandalaPaint,
      );
    }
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
    canvas.drawCircle(
      Offset(size.width * 0.72, 84),
      14,
      Paint()..color = sceneTheme.glow.withValues(alpha: 0.16),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.36, size.height * 0.22),
        width: 210,
        height: 58,
      ),
      ringPaint,
    );
    final nebulaPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              sceneTheme.glow.withValues(alpha: 0.2),
              sceneTheme.highlight.withValues(alpha: 0.08),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.28, size.height * 0.48),
              radius: size.width * 0.5,
            ),
          );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.28, size.height * 0.48),
        width: size.width * 0.72,
        height: size.height * 0.34,
      ),
      nebulaPaint,
    );

    final constellationPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final nodes = [
      Offset(size.width * 0.13, size.height * 0.68),
      Offset(size.width * 0.25, size.height * 0.62),
      Offset(size.width * 0.38, size.height * 0.7),
      Offset(size.width * 0.52, size.height * 0.56),
      Offset(size.width * 0.66, size.height * 0.66),
      Offset(size.width * 0.82, size.height * 0.58),
    ];
    for (var i = 0; i < nodes.length - 1; i++) {
      canvas.drawLine(nodes[i], nodes[i + 1], constellationPaint);
    }
    for (final node in nodes) {
      canvas.drawCircle(
        node,
        3,
        Paint()..color = sceneTheme.highlight.withValues(alpha: 0.28),
      );
    }
  }

  void _paintSeasonal(Canvas canvas, Size size) {
    final paint = Paint()..color = sceneTheme.highlight.withValues(alpha: 0.16);
    for (var i = 0; i < 20; i++) {
      final x = ((i * 23) % 100) / 100 * size.width;
      final y = 24 + ((i * 19) % 120).toDouble();
      final center = Offset(x, y);
      canvas.drawOval(
        Rect.fromCenter(center: center, width: 4 + (i % 3), height: 9),
        paint,
      );
    }
    final sunPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              sceneTheme.highlight.withValues(alpha: 0.16),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.74, size.height * 0.18),
              radius: 92,
            ),
          );
    canvas.drawCircle(
      Offset(size.width * 0.74, size.height * 0.18),
      92,
      sunPaint,
    );

    final branchPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final branch = Path()
      ..moveTo(size.width * -0.04, size.height * 0.34)
      ..cubicTo(
        size.width * 0.2,
        size.height * 0.26,
        size.width * 0.38,
        size.height * 0.36,
        size.width * 0.58,
        size.height * 0.28,
      );
    canvas.drawPath(branch, branchPaint);
    final blossomPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 12; i++) {
      final center = Offset(
        size.width * (0.08 + (((i * 9) % 54) / 100)),
        size.height * (0.25 + (((i * 13) % 18) / 100)),
      );
      for (var petal = 0; petal < 5; petal++) {
        canvas.save();
        canvas.translate(center.dx, center.dy);
        canvas.rotate((math.pi * 2 / 5) * petal);
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(0, -5), width: 4, height: 9),
          blossomPaint,
        );
        canvas.restore();
      }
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
    final scanPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          sceneTheme.highlight.withValues(alpha: 0.18),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 80));
    canvas.drawRect(Rect.fromLTWH(0, 86, size.width, 18), scanPaint);
    for (var i = 0; i < 5; i++) {
      final left = size.width * (0.08 + (i * 0.17));
      final top = size.height * (0.14 + ((i % 2) * 0.11));
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, top, 54, 28),
          const Radius.circular(6),
        ),
        paint,
      );
    }
    final glassPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 4; i++) {
      final rect = Rect.fromLTWH(
        size.width * (0.12 + i * 0.2),
        size.height * (0.54 + ((i % 2) * 0.08)),
        size.width * 0.16,
        size.height * 0.22,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(14)),
        glassPaint,
      );
    }

    final circuitPaint = Paint()
      ..color = sceneTheme.highlight.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 7; i++) {
      final y = size.height * (0.58 + i * 0.045);
      final path = Path()
        ..moveTo(size.width * 0.08, y)
        ..lineTo(size.width * 0.24, y)
        ..lineTo(size.width * 0.32, y + (i.isEven ? 18 : -18))
        ..lineTo(size.width * 0.58, y + (i.isEven ? 18 : -18))
        ..lineTo(size.width * 0.72, y);
      canvas.drawPath(path, circuitPaint);
      canvas.drawCircle(
        Offset(size.width * 0.72, y),
        3,
        Paint()..color = sceneTheme.highlight.withValues(alpha: 0.22),
      );
    }
    final holoPaint = Paint()
      ..color = sceneTheme.glow.withValues(alpha: 0.075)
      ..style = PaintingStyle.fill;
    final prism = Path()
      ..moveTo(size.width * 0.74, size.height * 0.18)
      ..lineTo(size.width * 0.94, size.height * 0.3)
      ..lineTo(size.width * 0.86, size.height * 0.48)
      ..lineTo(size.width * 0.66, size.height * 0.36)
      ..close();
    canvas.drawPath(prism, holoPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
