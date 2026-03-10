import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'arch_image_container.dart';
import 'orbit_decoration.dart';

/// Image showcase section for onboarding page 1.
///
/// Displays a large arch-shaped image (left-aligned, ~55% screen width)
/// with a smaller overlapping secondary image on the right that has a
/// violet/primary overlay tint. Both wrapped in a single tilted orbit.
class ImageShowcase extends StatelessWidget {
  const ImageShowcase({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final mainWidth = screenWidth * 0.55;
    final mainHeight = mainWidth * 1.4;
    final secondaryWidth = screenWidth * 0.30;
    final secondaryHeight = secondaryWidth * 1.3;

    return SizedBox(
      width: screenWidth * 0.88,
      height: mainHeight + 20,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Orbit decoration behind everything
          Positioned.fill(
            child: OrbitDecoration(
              isDark: isDark,
              variant: OrbitVariant.singleOrbit,
            ),
          ),

          // Main arch image - left-of-center, discus fish photo
          Positioned(
            left: 0,
            top: 10,
            child: ArchImageContainer(
              width: mainWidth,
              height: mainHeight,
              isDark: isDark,
              imagePath: 'assets/images/onboarding/discus-fish-1943755-1920_ver_1.jpg',
            ),
          ),

          // Secondary image - right, overlapping, with VIOLET overlay
          Positioned(
            right: 0,
            top: mainHeight * 0.2,
            child: Container(
              width: secondaryWidth,
              height: secondaryHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? AppColors.darkBorder.withValues(alpha: 0.6)
                      : AppColors.lightBorder.withValues(alpha: 0.5),
                ),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Real photo (reef with blue fish)
                  Image.asset(
                    'assets/images/onboarding/images.jpeg',
                    fit: BoxFit.cover,
                  ),
                  // Violet overlay tint
                  Container(
                    color: AppColors.primary.withValues(alpha: isDark ? 0.5 : 0.4),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
