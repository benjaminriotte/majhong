import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../../theme/app_theme.dart';
import '../models/tile_model.dart';

class TileWidget extends StatefulWidget {
  const TileWidget({
    super.key,
    required this.tile,
    required this.isFree,
    required this.isSelected,
    required this.isHinted,
    required this.isRemoving,
    required this.hasError,
    required this.onTap,
    required this.isFinalWindow,
    required this.revealIndex,
    this.removingPairIndex,
  });

  final TileModel tile;
  final bool isFree;
  final bool isSelected;
  final bool isHinted;
  final bool isRemoving;
  final bool hasError;
  final bool isFinalWindow;
  final int revealIndex;
  final int? removingPairIndex;
  final VoidCallback onTap;

  @override
  State<TileWidget> createState() => _TileWidgetState();
}

class _TileWidgetState extends State<TileWidget> with TickerProviderStateMixin {
  AnimationController? _hintPulseController;
  AnimationController? _hintArrivalController;
  AnimationController? _removalController;
  AnimationController? _revealController;
  Curve? _revealCurve;

  void _ensureControllers() {
    _hintPulseController ??= AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
    _hintArrivalController ??= AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _removalController ??= AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _revealController ??= AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 860),
    );
    _revealCurve ??= Interval(
      ((widget.revealIndex * 24) / 860).clamp(0.0, 0.5),
      1.0,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void initState() {
    super.initState();
    _ensureControllers();
    if (widget.isHinted) {
      _hintArrivalController!.forward(from: 0);
      _hintPulseController!.repeat();
    }
    if (widget.isRemoving) {
      _removalController!.forward(from: 0);
    }
    _revealController!.forward(from: 0);
  }

  @override
  void didUpdateWidget(covariant TileWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _ensureControllers();
    if (widget.isHinted && !oldWidget.isHinted) {
      _hintArrivalController!.forward(from: 0);
      _hintPulseController!
        ..value = 0
        ..repeat();
    } else if (!widget.isHinted && oldWidget.isHinted) {
      _hintArrivalController!
        ..stop()
        ..value = 0;
      _hintPulseController!
        ..stop()
        ..value = 0;
    }
    if (widget.isRemoving && !oldWidget.isRemoving) {
      _removalController!.forward(from: 0);
    } else if (!widget.isRemoving && oldWidget.isRemoving) {
      _removalController!
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _hintArrivalController?.dispose();
    _hintPulseController?.dispose();
    _removalController?.dispose();
    _revealController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _ensureControllers();
    final tile = widget.tile;
    final isHinted = widget.isHinted;
    final isSelected = widget.isSelected;
    final isRemoving = widget.isRemoving;
    final hasError = widget.hasError;
    final isFinalWindow = widget.isFinalWindow;
    final isFree = widget.isFree;
    final removalPairIndex = widget.removingPairIndex;
    final face = MahjongTileFace.parse(tile.symbol);
    final tileVariance = _tileVariance(tile.id);
    final layerFactor = (tile.layer.clamp(0, 4)) / 4.0;
    final shimmerWindowStart = 0.62 + ((tileVariance + 0.5) * 0.1);
    const shimmerWindowLength = 0.16;
    return AnimatedBuilder(
      animation: Listenable.merge([
        _hintPulseController!,
        _hintArrivalController!,
        _removalController!,
        _revealController!,
      ]),
      builder: (context, child) {
        final revealProgress = _revealCurve!.transform(
          _revealController!.value,
        );
        final revealDrop = 1 - revealProgress;
        final settleProgress = Curves.easeOut.transform(
          ((revealProgress - 0.82) / 0.18).clamp(0.0, 1.0),
        );
        final phase = _hintPulseController!.value * math.pi * 2.0;
        final hintPulse = 0.5 - (math.cos(phase) * 0.5);
        final driftWave = math.sin(phase - (math.pi * 0.18));
        final tiltWave = math.sin(phase - (math.pi * 0.08));
        final arrivalCurve = Curves.easeOutCubic.transform(
          _hintArrivalController!.value,
        );
        final arrivalPresence = 1.0 - arrivalCurve;
        final shimmerProgress = isHinted
            ? _shimmerProgress(
                _hintPulseController!.value,
                shimmerWindowStart,
                shimmerWindowLength,
              )
            : 0.0;
        final arrivalShimmerProgress = isHinted
            ? Curves.easeInOutCubic.transform(
                _hintArrivalController!.value.clamp(0.0, 1.0),
              )
            : 0.0;
        final removalTimeline = _removalController!.value;
        final removalProgress = Curves.easeInOutCubic.transform(
          (removalTimeline / 0.26).clamp(0.0, 1.0),
        );
        final contactPulse = isRemoving
            ? math.sin(
                math.pi *
                    Curves.easeOut.transform(
                      ((removalTimeline - 0.22) / 0.12).clamp(0.0, 1.0),
                    ),
              )
            : 0.0;
        final lift = isRemoving
            ? -8.0 - (removalProgress * 10.0) + (contactPulse * 2.4)
            : isSelected
            ? -10.0
            : isHinted
            ? -1.2 - (hintPulse * 2.8) - (arrivalPresence * 4.8)
            : (revealDrop * 16.0) - (settleProgress * 2.0);
        final removalDriftX = isRemoving
            ? ((removalPairIndex == 0 ? 1.0 : -1.0) *
                  (1 - removalProgress) *
                  5.0)
            : 0.0;
        final driftX = isRemoving
            ? removalDriftX
            : isHinted
            ? driftWave * 1.8
            : 0.0;
        final tilt = isRemoving
            ? (removalPairIndex == 0 ? -1 : 1) * (0.05 * (1 - removalProgress))
            : isHinted
            ? tiltWave * 0.016
            : 0.0;
        final isMuted = !isFree && !isSelected;
        final hintGlow = _hintGlowColor(face).withValues(
          alpha: 0.09 + (hintPulse * 0.09) + (arrivalPresence * 0.08),
        );
        final glowColor = hasError
            ? AppTheme.danger.withValues(alpha: 0.18)
            : isRemoving
            ? const Color(0xFFFFF1CF).withValues(
                alpha:
                    0.2 +
                    (0.14 * (1 - removalProgress)) +
                    (contactPulse * 0.22),
              )
            : isHinted
            ? hintGlow
            : isFinalWindow && isFree
            ? face.primary.withValues(alpha: 0.12)
            : Colors.transparent;
        final topColors = isMuted
            ? [
                _tint(const Color(0xFFC7B487), tileVariance * 0.016),
                _tint(const Color(0xFFB89E68), tileVariance * 0.012),
                _tint(const Color(0xFF9A7E4A), tileVariance * 0.008),
              ]
            : [
                _tint(const Color(0xFFFFF0B7), tileVariance * 0.018),
                _tint(const Color(0xFFF8D886), tileVariance * 0.014),
                _tint(const Color(0xFFE6BA63), tileVariance * 0.01),
              ];
        final backPlateColors = isMuted
            ? [
                _tint(const Color(0xFF69422E), tileVariance * 0.014),
                _tint(const Color(0xFF4D291E), tileVariance * 0.01),
              ]
            : [
                _tint(const Color(0xFF7C4C35), tileVariance * 0.014),
                _tint(const Color(0xFF5A2E22), tileVariance * 0.01),
              ];
        final liseretColor = isMuted
            ? const Color(0xFFE5C989)
            : const Color(0xFFFFF1C3);
        final separatorColor = hasError
            ? AppTheme.danger
            : isHinted
            ? const Color(0xFFE8D8AE)
            : isSelected
            ? face.primary
            : isMuted
            ? const Color(0xFF6D4C2D)
            : const Color(0xFFE8B356);

        return AnimatedScale(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          scale: isRemoving
              ? 1.04 + (0.035 * (1 - removalProgress)) + (contactPulse * 0.085)
              : isHinted
              ? 1.008 + (hintPulse * 0.022) + (arrivalPresence * 0.022)
              : revealProgress < 1
              ? 0.965 + (revealProgress * 0.045) - (settleProgress * 0.01)
              : isSelected
              ? 1.03
              : 1,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 220),
            opacity: isRemoving
                ? (1 -
                      Curves.easeInOutCubic.transform(
                        ((removalTimeline - 0.42) / 0.58).clamp(0.0, 1.0),
                      ))
                : 1,
            child: Transform.translate(
              offset: Offset(driftX, lift),
              child: Transform.rotate(
                angle: tilt,
                alignment: const Alignment(0, 0.86),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final depthX = (constraints.maxWidth * 0.082).clamp(
                      4.2,
                      6.6,
                    );
                    final depthY = (constraints.maxHeight * 0.062).clamp(
                      4.0,
                      6.8,
                    );
                    final faceInset = (constraints.maxWidth * 0.08).clamp(
                      4.2,
                      6.0,
                    );
                    final cornerRadius = (constraints.maxWidth * 0.145).clamp(
                      7.0,
                      12.0,
                    );

                    return InkWell(
                      borderRadius: BorderRadius.circular(cornerRadius),
                      onTap: widget.onTap,
                      child: draw3dTile(
                        constraints: constraints,
                        face: face,
                        isMuted: isMuted,
                        contactPulse: contactPulse,
                        glowColor: glowColor,
                        topColors: topColors,
                        backPlateColors: backPlateColors,
                        liseretColor: liseretColor,
                        separatorColor: separatorColor,
                        depthX: depthX,
                        depthY: depthY,
                        faceInset: faceInset,
                        cornerRadius: cornerRadius,
                        isHinted: isHinted,
                        hintPulse: hintPulse,
                        shimmerProgress: math.max(
                          shimmerProgress,
                          arrivalShimmerProgress,
                        ),
                        isSelected: isSelected,
                        isEmphasized: isSelected || isHinted,
                        layerFactor: layerFactor,
                        tileVariance: tileVariance,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget draw3dTile({
    required BoxConstraints constraints,
    required MahjongTileFace face,
    required bool isMuted,
    required double contactPulse,
    required Color glowColor,
    required List<Color> topColors,
    required List<Color> backPlateColors,
    required Color liseretColor,
    required Color separatorColor,
    required double depthX,
    required double depthY,
    required double faceInset,
    required double cornerRadius,
    required bool isHinted,
    required double hintPulse,
    required double shimmerProgress,
    required bool isSelected,
    required bool isEmphasized,
    required double layerFactor,
    required double tileVariance,
  }) {
    return CustomPaint(
      painter: _ThreeDTilePainter(
        isMuted: isMuted,
        contactPulse: contactPulse,
        glowColor: glowColor,
        topColors: topColors,
        backPlateColors: backPlateColors,
        liseretColor: liseretColor,
        separatorColor: separatorColor,
        depthX: depthX,
        depthY: depthY,
        cornerRadius: cornerRadius,
        isHinted: isHinted,
        hintPulse: hintPulse,
        shimmerProgress: shimmerProgress,
        isSelected: isSelected,
        isEmphasized: isEmphasized,
        layerFactor: layerFactor,
        tileVariance: tileVariance,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          faceInset,
          faceInset,
          depthX + faceInset,
          depthY + faceInset,
        ),
        child: _buildTileSymbol(
          face: face,
          isMuted: isMuted,
          isHinted: isHinted,
          contactPulse: contactPulse,
          hintPulse: hintPulse,
          layerFactor: layerFactor,
        ),
      ),
    );
  }

  Widget _buildTileSymbol({
    required MahjongTileFace face,
    required bool isMuted,
    required bool isHinted,
    required double contactPulse,
    required double hintPulse,
    required double layerFactor,
  }) {
    final shadowOpacity = isMuted ? 0.07 : 0.11 + (layerFactor * 0.02);
    final activeOpacity = isMuted
        ? 0.86
        : isHinted
        ? 1.0
        : 0.98 - (layerFactor * 0.02);
    return Stack(
      children: [
        Positioned.fill(
          left: 0.7,
          top: 0.9,
          child: Opacity(
            opacity: shadowOpacity,
            child: ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Colors.black54,
                BlendMode.srcIn,
              ),
              child: Image.asset(
                face.assetPath,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: activeOpacity,
            child: isMuted
                ? ColorFiltered(
                    colorFilter: const ColorFilter.matrix(<double>[
                      0.26,
                      0.58,
                      0.06,
                      0,
                      -6,
                      0.26,
                      0.58,
                      0.06,
                      0,
                      -6,
                      0.26,
                      0.58,
                      0.06,
                      0,
                      -6,
                      0,
                      0,
                      0,
                      1,
                      0,
                    ]),
                    child: Image.asset(
                      face.assetPath,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.medium,
                    ),
                  )
                : Image.asset(
                    face.assetPath,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.medium,
                  ),
          ),
        ),
        if (isHinted)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.12, -0.18),
                  radius: 0.96,
                  colors: [
                    const Color(
                      0xFFFFF8E7,
                    ).withValues(alpha: 0.08 + (hintPulse * 0.05)),
                    const Color(
                      0xFFD7E7CA,
                    ).withValues(alpha: 0.025 + (hintPulse * 0.03)),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.46, 1.0],
                ),
              ),
            ),
          ),
        if (contactPulse > 0)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, 0.04),
                    radius: 0.88,
                    colors: [
                      const Color(
                        0xFFFFF7E8,
                      ).withValues(alpha: 0.28 + (contactPulse * 0.30)),
                      const Color(
                        0xFFFFE6B0,
                      ).withValues(alpha: 0.12 + (contactPulse * 0.18)),
                      const Color(
                        0xFFFFD67A,
                      ).withValues(alpha: 0.02 + (contactPulse * 0.08)),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.26, 0.52, 1.0],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  static double _shimmerProgress(double value, double start, double length) {
    if (value < start || value > start + length) {
      return 0.0;
    }
    final local = ((value - start) / length).clamp(0.0, 1.0);
    return Curves.easeInOutSine.transform(local);
  }

  static Color _hintGlowColor(MahjongTileFace face) {
    switch (face.family) {
      case TileFamily.bamboo:
      case TileFamily.flower:
      case TileFamily.season:
        return const Color(0xFFD7E7CA);
      case TileFamily.dots:
      case TileFamily.characters:
      case TileFamily.wind:
      case TileFamily.dragon:
        return const Color(0xFFFFF4DE);
    }
  }

  static double _tileVariance(String id) {
    var hash = 0;
    for (final codeUnit in id.codeUnits) {
      hash = ((hash * 31) + codeUnit) & 0x7fffffff;
    }
    return ((hash % 1000) / 1000.0) - 0.5;
  }

  static Color _tint(Color color, double amount) {
    if (amount == 0) {
      return color;
    }
    final target = amount >= 0 ? Colors.white : const Color(0xFFB9B4A8);
    return Color.lerp(color, target, amount.abs()) ?? color;
  }
}

class _ThreeDTilePainter extends CustomPainter {
  const _ThreeDTilePainter({
    required this.isMuted,
    required this.contactPulse,
    required this.glowColor,
    required this.topColors,
    required this.backPlateColors,
    required this.liseretColor,
    required this.separatorColor,
    required this.depthX,
    required this.depthY,
    required this.cornerRadius,
    required this.isHinted,
    required this.hintPulse,
    required this.shimmerProgress,
    required this.isSelected,
    required this.isEmphasized,
    required this.layerFactor,
    required this.tileVariance,
  });

  final bool isMuted;
  final double contactPulse;
  final Color glowColor;
  final List<Color> topColors;
  final List<Color> backPlateColors;
  final Color liseretColor;
  final Color separatorColor;
  final double depthX;
  final double depthY;
  final double cornerRadius;
  final bool isHinted;
  final double hintPulse;
  final double shimmerProgress;
  final bool isSelected;
  final bool isEmphasized;
  final double layerFactor;
  final double tileVariance;

  @override
  void paint(Canvas canvas, Size size) {
    final faceRect = Rect.fromLTWH(
      0,
      0,
      size.width - depthX,
      size.height - depthY,
    );
    final backRect = faceRect.shift(Offset(depthX, depthY));
    final faceRRect = RRect.fromRectAndRadius(
      faceRect,
      Radius.circular(cornerRadius),
    );
    final innerRRect = RRect.fromRectAndRadius(
      faceRect.deflate(1.2),
      Radius.circular((cornerRadius - 1.2).clamp(2.0, cornerRadius)),
    );
    final backRRect = RRect.fromRectAndRadius(
      backRect,
      Radius.circular(cornerRadius),
    );

    final rightWall = Path()
      ..moveTo(
        faceRect.right - cornerRadius * 0.28,
        faceRect.top + cornerRadius * 0.42,
      )
      ..lineTo(
        backRect.right - cornerRadius * 0.18,
        backRect.top + cornerRadius * 0.7,
      )
      ..lineTo(
        backRect.right - cornerRadius * 0.18,
        backRect.bottom - cornerRadius * 0.72,
      )
      ..lineTo(
        faceRect.right - cornerRadius * 0.3,
        faceRect.bottom - cornerRadius * 0.42,
      )
      ..close();
    final bottomWall = Path()
      ..moveTo(
        faceRect.left + cornerRadius * 0.72,
        faceRect.bottom - cornerRadius * 0.2,
      )
      ..lineTo(
        faceRect.right - cornerRadius * 0.45,
        faceRect.bottom - cornerRadius * 0.2,
      )
      ..lineTo(
        backRect.right - cornerRadius * 0.2,
        backRect.bottom - cornerRadius * 0.55,
      )
      ..lineTo(
        backRect.left + cornerRadius * 0.9,
        backRect.bottom - cornerRadius * 0.55,
      )
      ..close();

    _drawShadowBlur(canvas, faceRRect);
    _drawBottomThicknessWall(canvas, bottomWall, backRect, faceRect);
    _drawRightThicknessWall(canvas, rightWall, backRect, faceRect);
    _drawTopFace(canvas, faceRect, faceRRect, backRRect);
    _drawBevelHighlightsAndShadows(canvas, faceRect, faceRRect, innerRRect);
  }

  void _drawShadowBlur(Canvas canvas, RRect faceRRect) {
    final globalShadowAlpha = isMuted
        ? 0.045 + (layerFactor * 0.01)
        : 0.075 + (layerFactor * 0.025);
    canvas.drawRRect(
      faceRRect.shift(Offset(depthX * 0.5, depthY * 0.85)),
      Paint()
        ..color = Colors.black.withValues(alpha: globalShadowAlpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    if (contactPulse > 0) {
      canvas.drawRRect(
        faceRRect.shift(Offset(depthX * 0.08, depthY * 0.12)),
        Paint()
          ..color = const Color(
            0xFFFFF3D8,
          ).withValues(alpha: 0.16 + (contactPulse * 0.28))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
      );
    }
    if (glowColor.a > 0) {
      canvas.drawRRect(
        faceRRect.shift(Offset(depthX * 0.18, depthY * 0.35)),
        Paint()
          ..color = glowColor
          ..maskFilter = MaskFilter.blur(
            BlurStyle.normal,
            isHinted ? 6 + (hintPulse * 2.2) : 5,
          ),
      );
    }
  }

  void _drawBottomThicknessWall(
    Canvas canvas,
    Path bottomWall,
    Rect backRect,
    Rect faceRect,
  ) {
    canvas.drawPath(
      bottomWall,
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                backPlateColors.first.withValues(alpha: 0.72),
                backPlateColors.last.withValues(alpha: 0.84),
              ],
              stops: const [0.0, 1.0],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.bottom,
                faceRect.width,
                depthY,
              ),
            ),
    );
    canvas.drawPath(
      bottomWall,
      Paint()
        ..color = Colors.white.withValues(
          alpha: 0.035 + (tileVariance.abs() * 0.01),
        )
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.7),
    );
  }

  void _drawRightThicknessWall(
    Canvas canvas,
    Path rightWall,
    Rect backRect,
    Rect faceRect,
  ) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(backRect, Radius.circular(cornerRadius)),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: backPlateColors,
        ).createShader(backRect),
    );
    canvas.drawPath(
      rightWall,
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                backPlateColors.first.withValues(alpha: 0.84),
                backPlateColors.last.withValues(alpha: 0.72),
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.right,
                faceRect.top,
                depthX,
                faceRect.height,
              ),
            ),
    );
    canvas.drawPath(
      rightWall,
      Paint()
        ..color = Colors.white.withValues(
          alpha: 0.025 + (tileVariance.abs() * 0.008),
        )
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.7),
    );
  }

  void _drawTopFace(
    Canvas canvas,
    Rect faceRect,
    RRect faceRRect,
    RRect backRRect,
  ) {
    canvas.drawRRect(
      faceRRect.shift(const Offset(0.45, 0.55)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = Colors.black.withValues(alpha: isMuted ? 0.02 : 0.035),
    );
    canvas.drawRRect(
      faceRRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: topColors,
          stops: const [0.0, 0.62, 1.0],
        ).createShader(faceRect),
    );
    canvas.drawRRect(
      faceRRect.deflate(1.0),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..color = liseretColor.withValues(alpha: isMuted ? 0.4 : 0.82),
    );
    canvas.save();
    canvas.clipRRect(faceRRect);
    canvas.drawRect(
      faceRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.02, -0.02),
          radius: 0.72,
          colors: [
            const Color(0xFFFFF9E0).withValues(
              alpha: (isMuted ? 0.08 : 0.2) + (tileVariance.abs() * 0.015),
            ),
            Colors.transparent,
          ],
        ).createShader(faceRect),
    );
    canvas.drawRect(
      faceRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.05),
          radius: 0.78,
          colors: [
            const Color(0xFFFFE9A8).withValues(
              alpha: (isMuted ? 0.05 : 0.145) + (tileVariance.abs() * 0.015),
            ),
            Colors.transparent,
          ],
        ).createShader(faceRect),
    );
    if (isHinted && shimmerProgress > 0) {
      _drawHintShimmer(canvas, faceRect);
    }
    canvas.drawRect(
      Rect.fromLTWH(
        faceRect.left,
        faceRect.top,
        faceRect.width,
        faceRect.height * 0.55,
      ),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(
                  0xFFFFFDF8,
                ).withValues(alpha: isMuted ? 0.04 : 0.085),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.top,
                faceRect.width,
                faceRect.height * 0.55,
              ),
            ),
    );
    canvas.drawRect(
      Rect.fromLTWH(faceRect.left, faceRect.bottom - 1.5, faceRect.width, 1.8),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: isMuted ? 0.035 : 0.07),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.bottom - 1.5,
                faceRect.width,
                1.8,
              ),
            ),
    );
    canvas.drawRect(
      Rect.fromLTWH(faceRect.right - 1.5, faceRect.top, 1.8, faceRect.height),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                Colors.black.withValues(alpha: isMuted ? 0.03 : 0.06),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.right - 1.5,
                faceRect.top,
                1.8,
                faceRect.height,
              ),
            ),
    );
    canvas.restore();
    if (contactPulse > 0) {
      canvas.drawRRect(
        faceRRect.inflate(1.0 + (contactPulse * 1.9)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4 + (contactPulse * 1.6)
          ..color = const Color(
            0xFFFFF2D2,
          ).withValues(alpha: 0.16 + (contactPulse * 0.30)),
      );
    }
    if (isHinted) {
      canvas.drawRRect(
        faceRRect.inflate(0.55 + (hintPulse * 0.4)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.05 + (hintPulse * 0.28)
          ..color = const Color(
            0xFFFFF3D8,
          ).withValues(alpha: 0.2 + (hintPulse * 0.1)),
      );
      canvas.drawRRect(
        faceRRect.inflate(1.15 + (hintPulse * 0.65)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8 + (hintPulse * 0.18)
          ..color = const Color(
            0xFFDDE8D1,
          ).withValues(alpha: 0.08 + (hintPulse * 0.08)),
      );
    }
    if (isSelected) {
      canvas.drawRRect(
        faceRRect.inflate(2.2),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.2
          ..color = const Color(
            0xFFFFF3C4,
          ).withValues(alpha: isMuted ? 0.42 : 0.92)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.2),
      );
      canvas.drawRRect(
        faceRRect.inflate(3.9),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.3
          ..color = const Color(
            0xFFE0B357,
          ).withValues(alpha: isMuted ? 0.24 : 0.58)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.5),
      );
    }
    canvas.drawRRect(
      faceRRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = isSelected
            ? 1.95
            : isEmphasized
            ? 1.15
            : 0.9
        ..color = isSelected
            ? const Color(0xFFFFE39A)
            : isHinted
            ? separatorColor.withValues(alpha: 0.72)
            : separatorColor,
    );
  }

  void _drawHintShimmer(Canvas canvas, Rect faceRect) {
    final sweepX =
        faceRect.left + ((faceRect.width + faceRect.height) * shimmerProgress);
    final shimmerStrength = math.sin(shimmerProgress * math.pi);
    canvas.save();
    canvas.translate(sweepX - (faceRect.height * 0.6), faceRect.center.dy);
    canvas.rotate(-0.52);
    final shimmerRect = Rect.fromCenter(
      center: Offset.zero,
      width: faceRect.width * 0.22,
      height: faceRect.height * 1.9,
    );
    final shimmerPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Colors.transparent,
          Colors.white.withValues(alpha: 0.015 + (shimmerStrength * 0.045)),
          const Color(
            0xFFFFF7E2,
          ).withValues(alpha: 0.028 + (shimmerStrength * 0.06)),
          Colors.transparent,
        ],
        stops: const [0.0, 0.35, 0.58, 1.0],
      ).createShader(shimmerRect)
      ..blendMode = BlendMode.screen;
    canvas.drawRect(shimmerRect, shimmerPaint);
    canvas.restore();
  }

  void _drawBevelHighlightsAndShadows(
    Canvas canvas,
    Rect faceRect,
    RRect faceRRect,
    RRect innerRRect,
  ) {
    canvas.save();
    canvas.clipRRect(faceRRect);
    canvas.drawRect(
      Rect.fromLTWH(faceRect.left, faceRect.bottom - 1.8, faceRect.width, 2.2),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(
                  alpha: isMuted ? 0.03 : 0.06 + (layerFactor * 0.02),
                ),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.bottom - 1.8,
                faceRect.width,
                2.2,
              ),
            ),
    );
    canvas.drawRect(
      Rect.fromLTWH(faceRect.right - 1.8, faceRect.top, 2.2, faceRect.height),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                Colors.black.withValues(
                  alpha: isMuted ? 0.025 : 0.05 + (layerFactor * 0.015),
                ),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.right - 1.8,
                faceRect.top,
                2.2,
                faceRect.height,
              ),
            ),
    );
    canvas.drawRect(
      faceRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: isMuted ? 0.07 : 0.11),
            Colors.transparent,
            Colors.black.withValues(alpha: isMuted ? 0.02 : 0.035),
          ],
          stops: const [0.0, 0.52, 1.0],
        ).createShader(faceRect),
    );
    canvas.drawRect(
      faceRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.45, -0.7),
          radius: 0.86,
          colors: [
            Colors.white.withValues(alpha: isMuted ? 0.015 : 0.045),
            Colors.transparent,
          ],
        ).createShader(faceRect),
    );
    canvas.drawRect(
      Rect.fromLTWH(faceRect.left, faceRect.top, faceRect.width, 5),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white.withValues(alpha: isMuted ? 0.04 : 0.085),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(faceRect.left, faceRect.top, faceRect.width, 5),
            ),
    );
    canvas.drawRect(
      Rect.fromLTWH(
        faceRect.left,
        faceRect.top,
        faceRect.width,
        faceRect.height * 0.16,
      ),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: isMuted ? 0.03 : 0.06),
                Colors.white.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.top,
                faceRect.width,
                faceRect.height * 0.16,
              ),
            ),
    );
    canvas.drawRect(
      Rect.fromLTWH(faceRect.left, faceRect.bottom - 5, faceRect.width, 5),
      Paint()
        ..shader =
            LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: isMuted ? 0.015 : 0.03),
              ],
            ).createShader(
              Rect.fromLTWH(
                faceRect.left,
                faceRect.bottom - 5,
                faceRect.width,
                5,
              ),
            ),
    );
    canvas.restore();

    canvas.drawRRect(
      innerRRect.shift(const Offset(0.35, 0.35)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = Colors.black.withValues(alpha: isMuted ? 0.02 : 0.03),
    );
    canvas.drawLine(
      Offset(faceRect.left + cornerRadius * 0.4, faceRect.top + 0.75),
      Offset(faceRect.right - cornerRadius * 0.56, faceRect.top + 0.75),
      Paint()
        ..color = Colors.white.withValues(alpha: isMuted ? 0.12 : 0.24)
        ..strokeWidth = 1.05
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(faceRect.left + 0.75, faceRect.top + cornerRadius * 0.4),
      Offset(faceRect.left + 0.75, faceRect.bottom - cornerRadius * 0.6),
      Paint()
        ..color = Colors.white.withValues(alpha: isMuted ? 0.1 : 0.18)
        ..strokeWidth = 0.98
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(faceRect.left + cornerRadius * 0.72, faceRect.bottom - 0.72),
      Offset(faceRect.right - cornerRadius * 0.34, faceRect.bottom - 0.72),
      Paint()
        ..color = Colors.black.withValues(alpha: isMuted ? 0.04 : 0.08)
        ..strokeWidth = 0.88
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(faceRect.right - 0.72, faceRect.top + cornerRadius * 0.6),
      Offset(faceRect.right - 0.72, faceRect.bottom - cornerRadius * 0.36),
      Paint()
        ..color = Colors.black.withValues(alpha: isMuted ? 0.038 : 0.072)
        ..strokeWidth = 0.84
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ThreeDTilePainter oldDelegate) {
    return isMuted != oldDelegate.isMuted ||
        contactPulse != oldDelegate.contactPulse ||
        glowColor != oldDelegate.glowColor ||
        liseretColor != oldDelegate.liseretColor ||
        separatorColor != oldDelegate.separatorColor ||
        depthX != oldDelegate.depthX ||
        depthY != oldDelegate.depthY ||
        cornerRadius != oldDelegate.cornerRadius ||
        isHinted != oldDelegate.isHinted ||
        hintPulse != oldDelegate.hintPulse ||
        shimmerProgress != oldDelegate.shimmerProgress ||
        isSelected != oldDelegate.isSelected ||
        isEmphasized != oldDelegate.isEmphasized ||
        layerFactor != oldDelegate.layerFactor ||
        tileVariance != oldDelegate.tileVariance ||
        topColors != oldDelegate.topColors ||
        backPlateColors != oldDelegate.backPlateColors;
  }
}

class _MahjongFacePainter extends CustomPainter {
  const _MahjongFacePainter({required this.face});

  final MahjongTileFace face;

  @override
  void paint(Canvas canvas, Size size) {
    switch (face.family) {
      case TileFamily.bamboo:
        _paintBamboo(canvas, size);
        break;
      case TileFamily.dots:
        _paintDots(canvas, size);
        break;
      case TileFamily.characters:
        _paintCharacterTile(canvas, size);
        break;
      case TileFamily.wind:
        _paintHonorGlyph(canvas, size, face.displayTop, face.primary);
        break;
      case TileFamily.dragon:
        if (face.displayTop == _glyphWhiteDragon) {
          _paintWhiteDragon(canvas, size);
        } else {
          _paintHonorGlyph(canvas, size, face.displayTop, face.primary);
        }
        break;
      case TileFamily.flower:
        _paintBonusTile(canvas, size, face);
        break;
      case TileFamily.season:
        _paintBonusTile(canvas, size, face);
        break;
    }
  }

  void _paintBonusTile(Canvas canvas, Size size, MahjongTileFace bonusFace) {
    _paintCenterGlyph(
      canvas,
      size,
      bonusFace.displayBottom ?? bonusFace.displayTop,
      bonusFace.primary,
      fontSize: size.width * 0.7,
      y: size.height * 0.22,
    );
  }

  void _paintBamboo(Canvas canvas, Size size) {
    final count = face.rank ?? 1;
    final positions = _bambooLayout(count, size);
    for (var i = 0; i < positions.length; i++) {
      final main = count == 3 && i > 0
          ? face.secondary
          : i.isEven
          ? face.primary
          : face.secondary;
      _drawBambooStick(canvas, positions[i], main);
    }
  }

  List<Offset> _bambooLayout(int count, Size size) {
    final center = size.center(Offset.zero);
    final dx = size.width * 0.25;
    final upper = -size.height * 0.26;
    final middle = 0.0;
    final lower = size.height * 0.26;
    switch (count) {
      case 1:
        return [center];
      case 2:
        return [
          center.translate(0, upper * 0.7),
          center.translate(0, lower * 0.7),
        ];
      case 3:
        return [
          center.translate(0, upper),
          center.translate(-dx, lower),
          center.translate(dx, lower),
        ];
      case 4:
        return [
          center.translate(-dx, upper),
          center.translate(dx, upper),
          center.translate(-dx, lower),
          center.translate(dx, lower),
        ];
      case 5:
        return [
          center.translate(-dx, upper),
          center.translate(dx, upper),
          center,
          center.translate(-dx, lower),
          center.translate(dx, lower),
        ];
      case 6:
        return [
          center.translate(-dx, upper),
          center.translate(dx, upper),
          center.translate(-dx, middle),
          center.translate(dx, middle),
          center.translate(-dx, lower),
          center.translate(dx, lower),
        ];
      case 7:
        return [
          center.translate(0, -size.height * 0.36),
          center.translate(-dx, -size.height * 0.14),
          center.translate(dx, -size.height * 0.14),
          center,
          center.translate(-dx, size.height * 0.18),
          center.translate(dx, size.height * 0.18),
          center.translate(0, size.height * 0.38),
        ];
      case 8:
        return [
          center.translate(-dx, -size.height * 0.36),
          center.translate(dx, -size.height * 0.36),
          center.translate(-dx, -size.height * 0.12),
          center.translate(dx, -size.height * 0.12),
          center.translate(-dx, size.height * 0.12),
          center.translate(dx, size.height * 0.12),
          center.translate(-dx, size.height * 0.36),
          center.translate(dx, size.height * 0.36),
        ];
      default:
        return [
          center.translate(-dx, -size.height * 0.34),
          center.translate(0, -size.height * 0.34),
          center.translate(dx, -size.height * 0.34),
          center.translate(-dx, 0),
          center.translate(0, 0),
          center.translate(dx, 0),
          center.translate(-dx, size.height * 0.34),
          center.translate(0, size.height * 0.34),
          center.translate(dx, size.height * 0.34),
        ];
    }
  }

  void _drawBambooStick(Canvas canvas, Offset center, Color main) {
    const width = 2.9;
    const height = 17.2;
    final paint = Paint()..color = main;
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: width, height: height * 0.7),
      const Radius.circular(1.8),
    );
    canvas.drawRRect(body, paint);

    final capHeight = height * 0.14;
    final capWidth = width * 1.95;
    final topCap = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy - height * 0.38),
        width: capWidth,
        height: capHeight,
      ),
      const Radius.circular(1.5),
    );
    final middleCap = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: capWidth * 1.08,
        height: capHeight * 0.95,
      ),
      const Radius.circular(1.5),
    );
    final bottomCap = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + height * 0.38),
        width: capWidth,
        height: capHeight,
      ),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(topCap, paint);
    canvas.drawRRect(middleCap, paint);
    canvas.drawRRect(bottomCap, paint);

    canvas.drawLine(
      Offset(center.dx, center.dy - height * 0.39),
      Offset(center.dx, center.dy + height * 0.39),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.18)
        ..strokeWidth = 0.45,
    );
  }

  void _paintDots(Canvas canvas, Size size) {
    final count = face.rank ?? 1;
    final positions = _dotLayout(count, size);
    for (var i = 0; i < positions.length; i++) {
      final color = _dotColorForIndex(i, count);
      _drawDot(canvas, positions[i], color);
    }
  }

  Color _dotColorForIndex(int index, int count) {
    if (count == 1) {
      return const Color(0xFF1F8458);
    }
    if (count == 2 || count == 3 || count == 4) {
      return index.isEven ? const Color(0xFF2E7FE8) : const Color(0xFFC65C67);
    }
    if (count >= 7) {
      return index % 3 == 0
          ? const Color(0xFFC65C67)
          : index.isEven
          ? const Color(0xFF2E7FE8)
          : const Color(0xFF1F8458);
    }
    return index.isEven ? const Color(0xFF2E7FE8) : const Color(0xFF1F8458);
  }

  void _drawDot(Canvas canvas, Offset center, Color color) {
    canvas.drawCircle(center, 5.2, Paint()..color = color);
    canvas.drawCircle(center, 3.5, Paint()..color = const Color(0xFFF7F2E7));
    canvas.drawCircle(
      center,
      2.0,
      Paint()..color = color.withValues(alpha: 0.9),
    );
    canvas.drawCircle(
      center.translate(-0.9, -1.0),
      0.7,
      Paint()..color = Colors.white.withValues(alpha: 0.55),
    );
  }

  List<Offset> _dotLayout(int count, Size size) {
    final center = size.center(Offset.zero).translate(0, 2);
    switch (count) {
      case 1:
        return [center];
      case 2:
        return [center.translate(0, -16), center.translate(0, 16)];
      case 3:
        return [center.translate(0, -21), center, center.translate(0, 21)];
      case 4:
        return [
          center.translate(-10, -16),
          center.translate(10, -16),
          center.translate(-10, 16),
          center.translate(10, 16),
        ];
      case 5:
        return [
          center.translate(-10, -16),
          center.translate(10, -16),
          center,
          center.translate(-10, 16),
          center.translate(10, 16),
        ];
      case 6:
        return [
          center.translate(-10, -20),
          center.translate(10, -20),
          center.translate(-10, 0),
          center.translate(10, 0),
          center.translate(-10, 20),
          center.translate(10, 20),
        ];
      case 7:
        return [
          center.translate(0, -24),
          center.translate(-10, -10),
          center.translate(10, -10),
          center,
          center.translate(-10, 14),
          center.translate(10, 14),
          center.translate(0, 28),
        ];
      case 8:
        return [
          center.translate(-10, -23),
          center.translate(10, -23),
          center.translate(-10, -7),
          center.translate(10, -7),
          center.translate(-10, 9),
          center.translate(10, 9),
          center.translate(-10, 25),
          center.translate(10, 25),
        ];
      default:
        return [
          center.translate(-10, -24),
          center.translate(0, -24),
          center.translate(10, -24),
          center.translate(-10, -6),
          center.translate(0, -6),
          center.translate(10, -6),
          center.translate(-10, 12),
          center.translate(0, 12),
          center.translate(10, 12),
        ];
    }
  }

  void _paintCharacterTile(Canvas canvas, Size size) {
    final topPainter = TextPainter(
      text: TextSpan(
        text: face.displayTop,
        style: TextStyle(
          color: face.secondary,
          fontSize: size.width * 0.34,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    topPainter.paint(
      canvas,
      Offset((size.width - topPainter.width) / 2, size.height * 0.08),
    );

    final centerPainter = TextPainter(
      text: TextSpan(
        text: face.displayBottom ?? _glyphCharacterTenThousand,
        style: TextStyle(
          color: face.primary,
          fontSize: size.width * 0.58,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    centerPainter.paint(
      canvas,
      Offset(
        (size.width - centerPainter.width) / 2,
        (size.height - centerPainter.height) / 2 + size.height * 0.08,
      ),
    );
  }

  void _paintHonorGlyph(Canvas canvas, Size size, String glyph, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: glyph,
        style: TextStyle(
          color: color,
          fontSize: size.width * 0.72,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(
        (size.width - painter.width) / 2,
        (size.height - painter.height) / 2,
      ),
    );
  }

  void _paintWhiteDragon(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.2,
        size.height * 0.14,
        size.width * 0.6,
        size.height * 0.64,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(
      rect,
      Paint()
        ..color = const Color(0xFFF8F3EA)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(
      rect,
      Paint()
        ..color = const Color(0xFF5E6B80)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    canvas.drawLine(
      Offset(size.width * 0.29, size.height * 0.46),
      Offset(size.width * 0.71, size.height * 0.46),
      Paint()
        ..color = const Color(0xFF5E6B80)
        ..strokeWidth = 1.7,
    );
  }

  void _paintTopGlyph(
    Canvas canvas,
    Size size,
    String glyph,
    Color color, {
    required double fontSize,
    required double y,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: glyph,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset((size.width - painter.width) / 2, y));
  }

  void _paintCenterGlyph(
    Canvas canvas,
    Size size,
    String glyph,
    Color color, {
    required double fontSize,
    required double y,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: glyph,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset((size.width - painter.width) / 2, y));
  }

  void _paintBottomGlyph(
    Canvas canvas,
    Size size,
    String glyph,
    Color color, {
    required double fontSize,
    required double y,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: glyph,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset((size.width - painter.width) / 2, y));
  }

  @override
  bool shouldRepaint(covariant _MahjongFacePainter oldDelegate) =>
      oldDelegate.face != face;
}

enum TileFamily { bamboo, dots, characters, wind, dragon, flower, season }

const _glyphOne = '\u4e00';
const _glyphTwo = '\u4e8c';
const _glyphThree = '\u4e09';
const _glyphFour = '\u56db';
const _glyphFive = '\u4e94';
const _glyphSix = '\u516d';
const _glyphSeven = '\u4e03';
const _glyphEight = '\u516b';
const _glyphNine = '\u4e5d';
const _glyphEast = '\u6771';
const _glyphSouth = '\u5357';
const _glyphWest = '\u897f';
const _glyphNorth = '\u5317';
const _glyphRedDragon = '\u4e2d';
const _glyphGreenDragon = '\u767C';
const _glyphWhiteDragon = '\u25A1';
const _glyphCharacterTenThousand = '\u842C';
const _glyphSpring = '\u6625';
const _glyphSummer = '\u590F';
const _glyphAutumn = '\u79CB';
const _glyphWinter = '\u51AC';
const _glyphPlum = '\u6885';
const _glyphOrchid = '\u862D';
const _glyphChrysanthemum = '\u83CA';
const _glyphBambooFlower = '\u7AF9';

@immutable
class MahjongTileFace {
  const MahjongTileFace({
    required this.family,
    required this.primary,
    required this.secondary,
    required this.assetPath,
    required this.displayTop,
    this.displayBottom,
    this.rank,
  });

  final TileFamily family;
  final Color primary;
  final Color secondary;
  final String assetPath;
  final String displayTop;
  final String? displayBottom;
  final int? rank;

  static MahjongTileFace parse(String code) {
    if (RegExp(r'^B[1-9]$').hasMatch(code)) {
      final rank = int.parse(code.substring(1));
      return MahjongTileFace(
        family: TileFamily.bamboo,
        primary: const Color(0xFF751B9A),
        secondary: const Color(0xFF4E8B20),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: '$rank',
        rank: rank,
      );
    }
    if (RegExp(r'^D[1-9]$').hasMatch(code)) {
      final rank = int.parse(code.substring(1));
      return MahjongTileFace(
        family: TileFamily.dots,
        primary: const Color(0xFF2C72D8),
        secondary: const Color(0xFFC94D59),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: '$rank',
        rank: rank,
      );
    }
    if (RegExp(r'^C[1-9]$').hasMatch(code)) {
      final rank = int.parse(code.substring(1));
      const numerals = [
        _glyphOne,
        _glyphTwo,
        _glyphThree,
        _glyphFour,
        _glyphFive,
        _glyphSix,
        _glyphSeven,
        _glyphEight,
        _glyphNine,
      ];
      return MahjongTileFace(
        family: TileFamily.characters,
        primary: const Color(0xFFBF4A47),
        secondary: const Color(0xFF232323),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: numerals[rank - 1],
        displayBottom: _glyphCharacterTenThousand,
        rank: rank,
      );
    }
    if (const {'WE', 'WS', 'WW', 'WN'}.contains(code)) {
      final glyphs = {
        'WE': _glyphEast,
        'WS': _glyphSouth,
        'WW': _glyphWest,
        'WN': _glyphNorth,
      };
      return MahjongTileFace(
        family: TileFamily.wind,
        primary: const Color(0xFF222222),
        secondary: const Color(0xFF65748A),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: glyphs[code] ?? _glyphEast,
      );
    }
    if (RegExp(r'^F[1-4]$').hasMatch(code)) {
      final rank = int.parse(code.substring(1));
      const glyphs = [
        _glyphPlum,
        _glyphOrchid,
        _glyphChrysanthemum,
        _glyphBambooFlower,
      ];
      const colors = [
        Color(0xFFC65752),
        Color(0xFF7A4FCB),
        Color(0xFFD08E21),
        Color(0xFF1F8458),
      ];
      return MahjongTileFace(
        family: TileFamily.flower,
        primary: colors[rank - 1],
        secondary: const Color(0xFF5E6B80),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: '',
        displayBottom: glyphs[rank - 1],
        rank: rank,
      );
    }
    if (RegExp(r'^S[1-4]$').hasMatch(code)) {
      final rank = int.parse(code.substring(1));
      const glyphs = [_glyphSpring, _glyphSummer, _glyphAutumn, _glyphWinter];
      const colors = [
        Color(0xFF1F8458),
        Color(0xFFC65752),
        Color(0xFFD08E21),
        Color(0xFF2C72D8),
      ];
      return MahjongTileFace(
        family: TileFamily.season,
        primary: colors[rank - 1],
        secondary: const Color(0xFF5E6B80),
        assetPath: 'assets/mahjong/classic/$code.png',
        displayTop: '',
        displayBottom: glyphs[rank - 1],
        rank: rank,
      );
    }
    final glyphs = {
      'DR': _glyphRedDragon,
      'DG': _glyphGreenDragon,
      'DW': _glyphWhiteDragon,
    };
    return MahjongTileFace(
      family: TileFamily.dragon,
      primary: code == 'DG'
          ? const Color(0xFF1E8E62)
          : code == 'DW'
          ? const Color(0xFF5E6B80)
          : const Color(0xFFC93B3B),
      secondary: const Color(0xFFCDD3DE),
      assetPath: 'assets/mahjong/classic/$code.png',
      displayTop: glyphs[code] ?? _glyphRedDragon,
    );
  }
}
