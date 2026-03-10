import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// A container shaped like a capsule / arch at the top (stadium shape).
///
/// Clips its child with a rounded top and rounded bottom,
/// creating the distinctive arch look from the onboarding mockups.
/// Can display a real image via [imagePath] or fall back to a
/// gradient placeholder with an icon.
class ArchImageContainer extends StatelessWidget {
  const ArchImageContainer({
    super.key,
    required this.width,
    required this.height,
    this.imagePath,
    this.child,
    this.gradient,
    this.icon,
    this.isDark = true,
  });

  final double width;
  final double height;
  final String? imagePath;
  final Widget? child;
  final Gradient? gradient;
  final IconData? icon;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(width / 2),
      topRight: Radius.circular(width / 2),
      bottomLeft: const Radius.circular(24),
      bottomRight: const Radius.circular(24),
    );

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(
          color: isDark
              ? AppColors.darkBorder.withValues(alpha: 0.6)
              : AppColors.lightBorder.withValues(alpha: 0.5),
          width: isDark ? 1.0 : 0.5,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      clipBehavior: Clip.antiAlias,
      child: imagePath != null
          ? Image.asset(
              imagePath!,
              fit: BoxFit.cover,
              width: width,
              height: height,
            )
          : child ?? _buildPlaceholder(),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ?? _defaultGradient,
      ),
      child: Center(
        child: Icon(
          icon ?? Icons.water_drop_outlined,
          size: 48,
          color: isDark
              ? Colors.white.withValues(alpha: 0.3)
              : AppColors.primary.withValues(alpha: 0.4),
        ),
      ),
    );
  }

  Gradient get _defaultGradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? [
                AppColors.primary.withValues(alpha: 0.3),
                AppColors.darkCard,
              ]
            : [
                AppColors.primary.withValues(alpha: 0.2),
                AppColors.lightSurface,
              ],
      );
}
