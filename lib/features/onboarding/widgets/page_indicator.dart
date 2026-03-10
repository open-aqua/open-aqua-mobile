import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Dot/dash page indicator for the onboarding flow.
///
/// Renders a row of indicators where the active page is represented
/// by an elongated dash and inactive pages by small circles.
/// Uses [AnimatedContainer] for smooth transitions (300ms).
class PageIndicator extends StatelessWidget {
  /// Creates a [PageIndicator].
  const PageIndicator({
    super.key,
    required this.pageCount,
    required this.currentPage,
    this.isDark = true,
  });

  /// Total number of pages.
  final int pageCount;

  /// Index of the currently active page (zero-based).
  final int currentPage;

  /// Whether to use dark mode colors.
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pageCount, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 28 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: isActive
                ? AppColors.primary
                : (isDark
                    ? Colors.white.withValues(alpha: 0.2)
                    : AppColors.lightTextSecondary.withValues(alpha: 0.3)),
          ),
        );
      }),
    );
  }
}
