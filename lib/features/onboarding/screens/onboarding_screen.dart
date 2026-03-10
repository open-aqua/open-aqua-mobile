import 'package:flutter/material.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../welcome/screens/welcome_screen.dart';
import '../widgets/arch_image_container.dart';
import '../widgets/floating_thumbnails.dart';
import '../widgets/image_showcase.dart';
import '../widgets/onboarding_page.dart';
import '../widgets/orbit_decoration.dart';

/// Two-page onboarding screen introducing the app features.
///
/// Page 1: Aquarium monitoring overview with large arch image (left) +
///         smaller violet-tinted image (right), single tilted orbit.
/// Page 2: Community / feature discovery with centered arch +
///         3 floating thumbnails positioned around it in a Stack.
///
/// After completing onboarding, navigates to [WelcomeScreen].
class OnboardingScreen extends StatefulWidget {
  /// Creates an [OnboardingScreen].
  const OnboardingScreen({
    super.key,
    required this.localeProvider,
    required this.themeProvider,
  });

  /// Provider for the current locale.
  final LocaleProvider localeProvider;

  /// Provider for the current theme mode.
  final ThemeProvider themeProvider;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _goToPreviousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _navigateToWelcome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return WelcomeScreen(
            localeProvider: widget.localeProvider,
            themeProvider: widget.themeProvider,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeProvider.isDarkMode(context);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (page) {
          setState(() => _currentPage = page);
        },
        children: [
          // Page 1: Aquarium monitoring overview
          _buildPage1(isDark),
          // Page 2: Community / features
          _buildPage2(isDark),
        ],
      ),
    );
  }

  /// Page 1: large arch left + secondary violet image right, single orbit.
  Widget _buildPage1(bool isDark) {
    final l10n = AppLocalizations.of(context)!;

    return OnboardingPage(
      isDark: isDark,
      imageSection: ImageShowcase(isDark: isDark),
      title: l10n.onboardingTitle1,
      subtitle: l10n.onboardingSubtitle1,
      buttonLabel: l10n.onboardingNext,
      onButtonPressed: _goToNextPage,
      currentPage: _currentPage,
      pageCount: 2,
    );
  }

  /// Page 2: centered arch + 3 floating thumbnails in Stack around it.
  Widget _buildPage2(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final archWidth = screenWidth * 0.45;
    final archHeight = archWidth * 1.35;
    final areaWidth = screenWidth * 0.85;
    final areaHeight = archHeight + 40;

    return OnboardingPage(
      isDark: isDark,
      showBackButton: true,
      onBackPressed: _goToPreviousPage,
      imageSection: SizedBox(
        width: areaWidth,
        height: areaHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Dual orbit decoration
            Positioned.fill(
              child: OrbitDecoration(
                isDark: isDark,
                variant: OrbitVariant.dualLines,
              ),
            ),

            // Main centered arch image - coral photo
            Positioned(
              left: (areaWidth - archWidth) / 2,
              top: 20,
              child: ArchImageContainer(
                width: archWidth,
                height: archHeight,
                isDark: isDark,
                imagePath: 'assets/images/onboarding/coral-1024x768.jpg',
              ),
            ),

            // Floating thumbnails around the arch - real photos
            Positioned.fill(
              child: FloatingThumbnails(
                isDark: isDark,
                thumbnails: const [
                  ThumbnailData(
                    imagePath: 'assets/images/onboarding/discus-fish-1943755-1920_ver_1.jpg',
                  ),
                  ThumbnailData(
                    imagePath: 'assets/images/onboarding/images.jpeg',
                  ),
                  ThumbnailData(
                    imagePath: 'assets/images/onboarding/coral-1024x768.jpg',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      title: l10n.onboardingTitle2,
      subtitle: l10n.onboardingSubtitle2,
      buttonLabel: l10n.onboardingGetStarted,
      onButtonPressed: _navigateToWelcome,
      currentPage: _currentPage,
      pageCount: 2,
    );
  }
}
