import 'dart:math';
import 'package:flutter/material.dart';
import '../models/star.dart';
import '../painters/space_painter.dart';

/// Animated space background with stars and connecting lines.
/// Uses [AnimationController] for smooth 60 FPS-friendly updates.
/// Paints in a 16:9 viewport for a cinematic look.
class SpaceBackground extends StatefulWidget {
  const SpaceBackground({
    super.key,
    required this.child,
    this.starCount = 55,
    this.aspectRatio = 16 / 9,
  });

  final Widget child;
  final int starCount;
  final double aspectRatio;

  @override
  State<SpaceBackground> createState() => _SpaceBackgroundState();
}

class _SpaceBackgroundState extends State<SpaceBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Star> _stars;
  late Size _size;
  final Random _random = Random(12345);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
    _size = Size.zero;
    _stars = [];
  }

  void _initStars(Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    if (_stars.isNotEmpty &&
        _size.width == size.width &&
        _size.height == size.height) {
      return;
    }
    _size = size;
    _stars = List.generate(
      widget.starCount,
      (_) => Star.random(_random, size.width, size.height),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Largest 16:9 (or [aspectRatio]) rect that fits inside [size].
  static Rect _viewport(Size size, double aspectRatio) {
    final w = size.width;
    final h = size.height;
    if (h * aspectRatio <= w) {
      final width = h * aspectRatio;
      return Rect.fromLTWH((w - width) / 2, 0, width, h);
    } else {
      final height = w / aspectRatio;
      return Rect.fromLTWH(0, (h - height) / 2, w, height);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final viewport = _viewport(size, widget.aspectRatio);
        final viewportSize = viewport.size;
        _initStars(viewportSize);
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value * 2 * pi;
            final list = _stars
                .map((s) =>
                    s.advance(t, viewportSize.width, viewportSize.height))
                .toList();
            return Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter: SpacePainter(
                    stars: list,
                    time: t,
                    viewport: viewport,
                  ),
                  size: size,
                ),
                widget.child,
              ],
            );
          },
        );
      },
    );
  }
}
