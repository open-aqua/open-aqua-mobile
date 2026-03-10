import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Data class representing a single floating thumbnail item.
class ThumbnailData {
  const ThumbnailData({
    required this.imagePath,
  });

  /// Asset path to the thumbnail image.
  final String imagePath;
}

/// Floating thumbnail cards positioned around a central image in a Stack.
///
/// Displays 3 small rounded cards (~65x65px) with real photos at:
/// - top-left
/// - top-right
/// - bottom-right
///
/// Matches the mockup layout (Clip path group-4/8).
class FloatingThumbnails extends StatelessWidget {
  const FloatingThumbnails({
    super.key,
    required this.thumbnails,
    required this.isDark,
  });

  final List<ThumbnailData> thumbnails;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Top-left thumbnail
          if (thumbnails.isNotEmpty)
            Positioned(
              left: -10,
              top: 10,
              child: _ThumbnailCard(
                data: thumbnails[0],
                isDark: isDark,
              ),
            ),

          // Top-right thumbnail
          if (thumbnails.length > 1)
            Positioned(
              right: -10,
              top: 20,
              child: _ThumbnailCard(
                data: thumbnails[1],
                isDark: isDark,
              ),
            ),

          // Bottom-right thumbnail
          if (thumbnails.length > 2)
            Positioned(
              right: 0,
              bottom: 15,
              child: _ThumbnailCard(
                data: thumbnails[2],
                isDark: isDark,
              ),
            ),
        ],
      ),
    );
  }
}

class _ThumbnailCard extends StatelessWidget {
  const _ThumbnailCard({
    required this.data,
    required this.isDark,
  });

  final ThumbnailData data;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: isDark ? 8 : 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        data.imagePath,
        fit: BoxFit.cover,
      ),
    );
  }
}
