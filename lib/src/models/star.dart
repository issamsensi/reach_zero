import 'dart:math';

/// Represents a single star in the space background with position,
/// radius, opacity, and drift for gentle animation.
class Star {
  Star({
    required this.x,
    required this.y,
    required this.radius,
    required this.opacity,
    required this.driftX,
    required this.driftY,
    required this.phase,
  });

  final double x;
  final double y;
  final double radius;
  final double opacity;
  final double driftX;
  final double driftY;
  final double phase;

  /// Creates a star with random parameters within given bounds.
  factory Star.random(Random random, double width, double height) {
    return Star(
      x: random.nextDouble() * width,
      y: random.nextDouble() * height,
      radius: 0.5 + random.nextDouble() * 1.5,
      opacity: 0.3 + random.nextDouble() * 0.5,
      driftX: (random.nextDouble() - 0.5) * 0.8,
      driftY: (random.nextDouble() - 0.5) * 0.8,
      phase: random.nextDouble() * 2 * pi,
    );
  }

  /// Returns a new star with position updated by drift and time.
  Star advance(double time, double width, double height) {
    double nx = x + driftX * sin(time + phase);
    double ny = y + driftY * cos(time + phase * 0.7);
    nx = nx.clamp(0.0, width);
    ny = ny.clamp(0.0, height);
    return Star(
      x: nx,
      y: ny,
      radius: radius,
      opacity: opacity,
      driftX: driftX,
      driftY: driftY,
      phase: phase,
    );
  }

  /// Squared distance to another star (avoids sqrt for comparisons).
  double distanceSquaredTo(Star other) {
    final dx = x - other.x;
    final dy = y - other.y;
    return dx * dx + dy * dy;
  }
}
