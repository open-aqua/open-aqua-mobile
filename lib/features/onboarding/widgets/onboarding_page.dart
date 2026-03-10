import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import 'page_indicator.dart';

/// A single reusable onboarding page layout.
///
/// Layout (top to bottom):
/// - SafeArea top bar with optional back button
/// - Expanded image section (Stack with images + orbit)
/// - Title + subtitle
/// - Page indicator
/// - Primary action button
/// - Bottom padding
class OnboardingPage extends StatelessWidget {
  /// Creates an [OnboardingPage].
  const OnboardingPage({
    super.key,
    required this.imageSection,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onButtonPressed,
    required this.isDark,
    this.showBackButton = false,
    this.onBackPressed,
    required this.currentPage,
    required this.pageCount,
  });

  /// The visual showcase widget (images, orbit, etc.).
  final Widget imageSection;

  /// Page title text.
  final String title;

  /// Page subtitle / description text.
  final String subtitle;

  /// Label for the primary action button.
  final String buttonLabel;

  /// Callback when the primary button is pressed.
  final VoidCallback onButtonPressed;

  /// Whether the page uses dark mode colors.
  final bool isDark;

  /// Whether to show a back button at the top left.
  final bool showBackButton;

  /// Callback when the back button is pressed.
  final VoidCallback? onBackPressed;

  /// Current page index for the page indicator.
  final int currentPage;

  /// Total number of pages for the page indicator.
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            // Top bar with optional back button
            SizedBox(
              height: 56,
              child: Row(
                children: [
                  if (showBackButton)
                    GestureDetector(
                      onTap: onBackPressed,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isDark
                              ? AppColors.darkCard
                              : AppColors.lightSurface,
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder,
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Image section - flexible to take available space
            Expanded(
              flex: 5,
              child: Center(child: imageSection),
            ),

            const SizedBox(height: 20),

            // Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
              ),
            ),

            const SizedBox(height: 12),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ),

            const Spacer(),

            // Page indicator
            PageIndicator(
              pageCount: pageCount,
              currentPage: currentPage,
              isDark: isDark,
            ),

            const SizedBox(height: 24),

            // Primary action button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: onButtonPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: Text(buttonLabel),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
