import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Variant of the orbit decoration pattern.
enum OrbitVariant {
  /// Page 1: single tilted ellipse with 3 colored dots.
  singleOrbit,

  /// Page 2: two dashed lines connecting floating thumbnails.
  dualLines,
}

/// A [CustomPainter] that draws dashed orbital ellipses with colored dots.
///
/// [OrbitVariant.singleOrbit]: one large tilted ellipse (~15-20 deg) with
/// 3 accent dots placed along the orbit path.
///
/// [OrbitVariant.dualLines]: two dashed elliptical arcs with smaller dots,
/// representing connections between floating thumbnail cards.
class OrbitDecorationPainter extends CustomPainter {
  /// Creates an [OrbitDecorationPainter].
  const OrbitDecorationPainter({
    this.orbitColor = const Color(0x30FFFFFF),
    this.dashLength = 6.0,
    this.dashGap = 4.0,
    this.strokeWidth = 1.5,
    this.dotPositions = const [0.12, 0.42, 0.72],
    this.dotColors = const [
      AppColors.accentGreen,
      AppColors.accentYellow,
      AppColors.accentPink,
    ],
    this.dotRadius = 5.0,
    this.variant = OrbitVariant.singleOrbit,
    this.tiltDegrees = 15.0,
  });

  /// Color of the dashed orbital line.
  final Color orbitColor;

  /// Length of each dash segment.
  final double dashLength;

  /// Gap between dash segments.
  final double dashGap;

  /// Stroke width of the orbital line.
  final double strokeWidth;

  /// Positions (0.0 to 1.0) along the orbit where dots appear.
  final List<double> dotPositions;

  /// Colors for each dot (should match [dotPositions] length).
  final List<Color> dotColors;

  /// Radius of the colored dots.
  final double dotRadius;

  /// Which variant of orbit to draw.
  final OrbitVariant variant;

  /// Tilt angle in degrees for the orbit.
  final double tiltDegrees;

  @override
  void paint(Canvas canvas, Size size) {
    switch (variant) {
      case OrbitVariant.singleOrbit:
        _paintSingleOrbit(canvas, size);
      case OrbitVariant.dualLines:
        _paintDualLines(canvas, size);
    }
  }

  void _paintSingleOrbit(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.45, size.height * 0.48);
    final radiusX = size.width * 0.48;
    final radiusY = size.height * 0.44;
    final tiltRadians = tiltDegrees * math.pi / 180;

    // Draw the tilted dashed ellipse
    _drawDashedEllipse(canvas, center, radiusX, radiusY, tiltRadians);

    // Draw colored dots along the tilted orbit
    for (var i = 0; i < dotPositions.length; i++) {
      final angle = dotPositions[i] * 2 * math.pi;
      final rawX = radiusX * math.cos(angle);
      final rawY = radiusY * math.sin(angle);
      // Apply tilt rotation
      final rotatedX =
          rawX * math.cos(tiltRadians) - rawY * math.sin(tiltRadians);
      final rotatedY =
          rawX * math.sin(tiltRadians) + rawY * math.cos(tiltRadians);
      final dotCenter = Offset(center.dx + rotatedX, center.dy + rotatedY);

      final dotPaint = Paint()
        ..color =
            i < dotColors.length ? dotColors[i] : AppColors.accentBlue;

      canvas.drawCircle(dotCenter, dotRadius, dotPaint);
    }
  }

  void _paintDualLines(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.48);

    // First ellipse: wider, slight tilt
    final rx1 = size.width * 0.50;
    final ry1 = size.height * 0.42;
    const tilt1 = 12.0 * math.pi / 180;
    _drawDashedEllipse(canvas, center, rx1, ry1, tilt1);

    // Second ellipse: narrower, opposite tilt
    final rx2 = size.width * 0.38;
    final ry2 = size.height * 0.36;
    const tilt2 = -18.0 * math.pi / 180;
    _drawDashedEllipse(canvas, center, rx2, ry2, tilt2);

    // Smaller dots along both orbits
    final smallDotPositions = [0.1, 0.35, 0.6, 0.85];
    final smallDotColors = [
      AppColors.accentGreen,
      AppColors.accentYellow,
      AppColors.accentPink,
      AppColors.accentBlue,
    ];

    for (var i = 0; i < smallDotPositions.length; i++) {
      final angle = smallDotPositions[i] * 2 * math.pi;

      // Dots on first ellipse
      final rawX1 = rx1 * math.cos(angle);
      final rawY1 = ry1 * math.sin(angle);
      final rotX1 = rawX1 * math.cos(tilt1) - rawY1 * math.sin(tilt1);
      final rotY1 = rawX1 * math.sin(tilt1) + rawY1 * math.cos(tilt1);

      canvas.drawCircle(
        Offset(center.dx + rotX1, center.dy + rotY1),
        3.5,
        Paint()..color = smallDotColors[i].withValues(alpha: 0.7),
      );
    }
  }

  void _drawDashedEllipse(
    Canvas canvas,
    Offset center,
    double radiusX,
    double radiusY,
    double tiltRadians,
  ) {
    final paint = Paint()
      ..color = orbitColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const totalAngle = 2 * math.pi;
    // Approximate circumference using Ramanujan's formula
    final circumference = math.pi *
        (3 * (radiusX + radiusY) -
            math.sqrt(
                (3 * radiusX + radiusY) * (radiusX + 3 * radiusY)));
    final dashCount = circumference / (dashLength + dashGap);
    final anglePerDash = totalAngle / dashCount;
    final dashAngle =
        anglePerDash * (dashLength / (dashLength + dashGap));

    var currentAngle = 0.0;
    while (currentAngle < totalAngle) {
      final path = Path();
      const steps = 4;
      final stepAngle = dashAngle / steps;

      for (var i = 0; i <= steps; i++) {
        final a = currentAngle + stepAngle * i;
        final rawX = radiusX * math.cos(a);
        final rawY = radiusY * math.sin(a);
        // Apply tilt rotation
        final rotatedX =
            rawX * math.cos(tiltRadians) - rawY * math.sin(tiltRadians);
        final rotatedY =
            rawX * math.sin(tiltRadians) + rawY * math.cos(tiltRadians);
        final px = center.dx + rotatedX;
        final py = center.dy + rotatedY;

        if (i == 0) {
          path.moveTo(px, py);
        } else {
          path.lineTo(px, py);
        }
      }

      canvas.drawPath(path, paint);
      currentAngle += anglePerDash;
    }
  }

  @override
  bool shouldRepaint(covariant OrbitDecorationPainter oldDelegate) {
    return orbitColor != oldDelegate.orbitColor ||
        variant != oldDelegate.variant ||
        dotPositions != oldDelegate.dotPositions;
  }
}

/// Widget wrapper around [OrbitDecorationPainter].
///
/// Sizes itself to fill available space and paints the orbital decoration
/// behind any child widget.
class OrbitDecoration extends StatelessWidget {
  /// Creates an [OrbitDecoration].
  const OrbitDecoration({
    super.key,
    this.child,
    this.isDark = true,
    this.variant = OrbitVariant.singleOrbit,
  });

  /// Optional child widget drawn on top of the orbit.
  final Widget? child;

  /// Whether to use dark-mode orbit colors.
  final bool isDark;

  /// Which orbit variant to render.
  final OrbitVariant variant;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: OrbitDecorationPainter(
        orbitColor: isDark
            ? Colors.white.withValues(alpha: 0.12)
            : AppColors.primary.withValues(alpha: 0.15),
        variant: variant,
      ),
      child: child ?? const SizedBox.expand(),
    );
  }
}
