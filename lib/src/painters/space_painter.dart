import 'dart:math';
import 'package:flutter/material.dart';
import '../models/star.dart';

/// Maximum pixel distance between two stars to draw a connecting line.
const double _lineMaxDistance = 100.0;
const double _lineMaxDistanceSquared = _lineMaxDistance * _lineMaxDistance;

/// Paints the deep-space background: gradient, stars, and thin lines
/// between nearby stars. Used with [CustomPainter] and repaint.
/// If [viewport] is set, the space is drawn in that 16:9 area only.
class SpacePainter extends CustomPainter {
  SpacePainter({
    required this.stars,
    required this.time,
    this.viewport,
  });

  final List<Star> stars;
  final double time;
  final Rect? viewport;

  static const Color _baseColor = Color(0xFF0A0612);
  static const Color _midColor = Color(0xFF12102A);
  static const Color _topColor = Color(0xFF1A1535);

  @override
  void paint(Canvas canvas, Size size) {
    final drawSize = viewport?.size ?? size;
    if (viewport != null) {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = _baseColor,
      );
      canvas.save();
      canvas.translate(viewport!.left, viewport!.top);
    }
    _drawGradient(canvas, drawSize);
    _drawNebulaGlow(canvas, drawSize);
    _drawLines(canvas, drawSize);
    _drawStars(canvas, drawSize);
    if (viewport != null) {
      canvas.restore();
    }
  }

  void _drawGradient(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    const gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [_topColor, _midColor, _baseColor],
      stops: [0.0, 0.5, 1.0],
    );
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
  }

  void _drawNebulaGlow(Canvas canvas, Size size) {
    final random = Random(42);
    for (int i = 0; i < 3; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final r = 80.0 + random.nextDouble() * 120;
      final opacity = 0.03 + 0.02 * sin(time * 0.3 + i);
      canvas.drawCircle(
        Offset(x, y),
        r,
        Paint()
          ..color = Color(0xFF2A1F4A).withValues(alpha: opacity.clamp(0.0, 1.0))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60),
      );
    }
  }

  void _drawLines(Canvas canvas, Size size) {
    const lineColors = [
      Color(0x44FFFFFF),
      Color(0x4488AAFF),
      Color(0x44AA88DD),
    ];
    final random = Random(7);

    for (int i = 0; i < stars.length; i++) {
      final a = stars[i];
      for (int j = i + 1; j < stars.length; j++) {
        final b = stars[j];
        if (a.distanceSquaredTo(b) > _lineMaxDistanceSquared) continue;
        final dist = sqrt(a.distanceSquaredTo(b));
        final alpha = (1.0 - dist / _lineMaxDistance) * 0.35;
        final color = lineColors[random.nextInt(lineColors.length)]
            .withValues(alpha: alpha.clamp(0.0, 1.0));
        canvas.drawLine(
          Offset(a.x, a.y),
          Offset(b.x, b.y),
          Paint()
            ..color = color
            ..strokeWidth = 0.8
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  void _drawStars(Canvas canvas, Size size) {
    for (final star in stars) {
      final opacity = (star.opacity * (0.85 + 0.15 * sin(time + star.phase)))
          .clamp(0.0, 1.0);
      canvas.drawCircle(
        Offset(star.x, star.y),
        star.radius,
        Paint()
          ..color = Colors.white.withValues(alpha: opacity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, star.radius),
      );
      canvas.drawCircle(
        Offset(star.x, star.y),
        star.radius * 0.5,
        Paint()..color = Colors.white.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(SpacePainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.stars != stars ||
        oldDelegate.viewport != viewport;
  }
}
