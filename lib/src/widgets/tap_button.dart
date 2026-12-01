import 'package:flutter/material.dart';

/// Circular main button with subtle press-down effect and optional icon.
class TapButton extends StatefulWidget {
  const TapButton({
    super.key,
    required this.onPressed,
    this.size = 80,
    this.showArrow = true,
  });

  final VoidCallback onPressed;
  final double size;
  final bool showArrow;

  @override
  State<TapButton> createState() => _TapButtonState();
}

class _TapButtonState extends State<TapButton> {
  bool _pressed = false;

  static const Color _normalColor = Color(0xFFEAEAEA);
  static const Color _pressedColor = Color(0xFFD4D4D4);
  static const double _pressOffset = 3;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        widget.onPressed();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _pressed ? _pressOffset : 0, 0),
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _pressed ? _pressedColor : _normalColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: widget.showArrow
            ? Icon(
                Icons.keyboard_arrow_down_rounded,
                size: widget.size * 0.5,
                color: Colors.black38,
              )
            : null,
      ),
    );
  }
}
