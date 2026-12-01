import 'package:flutter/material.dart';

class ReachZeroButton extends StatefulWidget {
  final VoidCallback onTap;

  const ReachZeroButton({super.key, required this.onTap});

  @override
  State<ReachZeroButton> createState() => _ReachZeroButtonState();
}

class _ReachZeroButtonState extends State<ReachZeroButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      // We don't need bounds here if we use Tween
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    widget.onTap();
    // Play animation: forward then reverse
    _controller.forward(from: 0.0).then((_) {
      _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value, 
            child: child,
          );
        },
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.cyanAccent,
                Colors.cyan,
              ],
            ),
            boxShadow: [
              // Outer glow
              BoxShadow(
                color: Colors.cyanAccent.withValues(alpha: 0.6),
                blurRadius: 20,
                spreadRadius: 2,
              ),
              // Inner depth (simulated with negative-like shadow or just a darker one below)
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: const Offset(4, 4),
              ),
              // Inner highlight (top left) - actually standard BoxShadow is outer.
              // We'll stick to a nice outer glow and the gradient providing internal depth.
            ],
          ),
        ),
      ),
    );
  }
}
