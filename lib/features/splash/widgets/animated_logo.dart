import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Animated logo widget with a fade-in + scale entrance animation.
///
/// Shows a large [Icons.water_drop] icon without any container/box.
/// In dark mode the icon is primary-colored; in light mode it is white.
class AnimatedLogo extends StatelessWidget {
  /// Creates an [AnimatedLogo].
  ///
  /// [animation] controls both the fade and scale transitions.
  /// [isDark] determines the icon color (primary vs white).
  const AnimatedLogo({
    super.key,
    required this.animation,
    required this.isDark,
  });

  /// The driving animation (0.0 to 1.0).
  final Animation<double> animation;

  /// Whether the current theme is dark mode.
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        ),
        child: Icon(
          Icons.water_drop,
          size: 80,
          color: isDark ? AppColors.primary : Colors.white,
        ),
      ),
    );
  }
}
