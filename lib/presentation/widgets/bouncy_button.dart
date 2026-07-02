import 'package:flutter/material.dart';

/// A premium, highly customizable button that adds a playful bouncy effect on tap.
///
/// How it works under the hood:
/// 1. When the user presses down, we quickly animate the button to scale down (shrink).
/// 2. When the user releases the press, we play the animation backward to return to full size.
/// 3. By using an **elastic curve** during the scale-up (reverse) animation, we achieve
///    a delightful bounce/spring effect that mimics real-world physics.
class BouncyButton extends StatefulWidget {
  /// The widget containing the visual contents of the button (e.g. Text, Container, Icon).
  final Widget child;

  /// The action to trigger when the button is clicked/tapped.
  final VoidCallback? onTap;

  /// The scale ratio to shrink to when pressed.
  /// Defaults to `0.92` (meaning it shrinks to 92% of its original size).
  final double scaleFactor;

  /// The duration of the shrink/press-down animation.
  /// Defaults to a rapid 100 milliseconds for instant visual feedback.
  final Duration duration;

  /// The duration of the release/scale-up springy bounce animation.
  /// Defaults to 400 milliseconds to give the spring simulation time to bounce and settle.
  final Duration reverseDuration;

  const BouncyButton({
    Key? key,
    required this.child,
    this.onTap,
    this.scaleFactor = 0.92,
    this.duration = const Duration(milliseconds: 100),
    this.reverseDuration = const Duration(milliseconds: 400),
  }) : super(key: key);

  /// A pre-styled premium modern bouncy button featuring a gradient background,
  /// soft elevation shadow, clean typography, and customizable icon.
  static Widget modern({
    Key? key,
    required String text,
    required VoidCallback onTap,
    IconData? icon,
    Gradient? gradient,
    Color? textColor,
    double height = 56,
    double minWidth = 160,
  }) {
    return BouncyButton(
      key: key,
      onTap: onTap,
      child: Container(
        height: height,
        constraints: BoxConstraints(minWidth: minWidth),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          // Uses an energetic purple-to-indigo gradient as default
          gradient: gradient ??
              const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4F46E5).withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: textColor ?? Colors.white, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  State<BouncyButton> createState() => _BouncyButtonState();
}

// SingleTickerProviderStateMixin provides the vsync ticker required by AnimationController.
class _BouncyButtonState extends State<BouncyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize the AnimationController which drives the animation timer.
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,               // Duration for moving forward (scaling down)
      reverseDuration: widget.reverseDuration, // Duration for moving backward (bouncing back up)
    );

    // Map the linear 0.0 -> 1.0 progress of the controller to the scale range.
    // At value 0.0 (unpressed), scale is 1.0.
    // At value 1.0 (fully pressed), scale is widget.scaleFactor.
    _scaleAnimation = Tween<double>(
      begin: 1.0, 
      end: widget.scaleFactor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        // EaseIn curve gives a smooth start when pressing down
        curve: Curves.easeIn,
        // ElasticOut curve creates the bouncy spring physical effect when returning to 1.0
        reverseCurve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    // Always dispose controllers to prevent memory leaks.
    _controller.dispose();
    super.dispose();
  }

  // Triggered the instant the user presses the screen.
  // We play the animation forward (scaling the button down).
  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  // Triggered when the user lifts their finger, completing the tap action.
  // We trigger the bounce-back animation and fire the onTap callback.
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    if (widget.onTap != null) {
      widget.onTap!();
    }
  }

  // Triggered if the user drags their finger off the button before lifting it.
  // We play the bounce-back animation to reset the button size without firing onTap.
  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      // HitTestBehavior.opaque ensures the entire area receives gesture taps,
      // even empty spaces or transparent areas of the child.
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(
        scale: _scaleAnimation, 
        child: widget.child,
      ),
    );
  }
}
