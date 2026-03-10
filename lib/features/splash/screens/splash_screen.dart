import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/service_locator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../onboarding/screens/onboarding_screen.dart';
import '../widgets/animated_logo.dart';
import '../widgets/version_label.dart';

/// Full-screen splash shown at application launch.
///
/// Dark mode: dark background (#0A0E21), primary-colored logo + title.
/// Light mode: primary-colored background (#5B5FEF), white logo + title.
///
/// Plays a staggered fade-in animation for the logo, title, and version
/// label, then checks for an existing auth token to decide whether to
/// navigate to the onboarding flow or the main dashboard.
class SplashScreen extends StatefulWidget {
  /// Creates a [SplashScreen].
  const SplashScreen({
    super.key,
    required this.localeProvider,
    required this.themeProvider,
  });

  /// Provider for the current locale.
  final LocaleProvider localeProvider;

  /// Provider for the current theme mode.
  final ThemeProvider themeProvider;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _titleController;
  late final AnimationController _versionController;

  @override
  void initState() {
    super.initState();

    // Logo: fade + scale, 800ms
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Title: fade, 600ms, delay 400ms
    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // Version: fade, 600ms, delay 800ms
    _versionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    // Staggered entrance animations
    _logoController.forward();

    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _titleController.forward();

    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _versionController.forward();

    // Wait for total ~2.5s then navigate
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;

    await _navigateBasedOnAuth();
  }

  Future<void> _navigateBasedOnAuth() async {
    final tokenStorage = ServiceLocator.instance.tokenStorage;
    final hasToken = await tokenStorage.hasToken();

    if (!mounted) return;

    if (hasToken) {
      // TODO: Navigate to dashboard / aquarium check flow
      // For now, go to onboarding as a fallback
      _navigateToOnboarding();
    } else {
      _navigateToOnboarding();
    }
  }

  void _navigateToOnboarding() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return OnboardingScreen(
            localeProvider: widget.localeProvider,
            themeProvider: widget.themeProvider,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _titleController.dispose();
    _versionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeProvider.isDarkMode(context);
    final l10n = AppLocalizations.of(context)!;

    // Dark: dark navy background; Light: solid primary (indigo) background
    final backgroundColor =
        isDark ? AppColors.darkBackground : AppColors.primary;

    // Dark: primary-colored text; Light: white text
    final textColor = isDark ? AppColors.primary : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),

              // Animated logo (bare icon, no container)
              AnimatedLogo(
                animation: _logoController,
                isDark: isDark,
              ),

              const SizedBox(height: 20),

              // Animated title
              FadeTransition(
                opacity: _titleController,
                child: Text(
                  l10n.appName,
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),

              const Spacer(flex: 3),

              // Animated version label (always white with opacity)
              VersionLabel(
                animation: _versionController,
                label: l10n.versionLabel('1.0.0'),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
