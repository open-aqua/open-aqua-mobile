import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/screens/login_screen.dart';
import '../widgets/auth_buttons_section.dart';
import '../widgets/hero_image_section.dart';
import '../widgets/terms_footer.dart';

/// Welcome / Auth Gate screen shown after onboarding.
///
/// Matches mockup layout (Clip path group-5.png / group-9.png):
/// - Hero photo (~45% screen) edge-to-edge with dark overlay gradient
/// - Gap then title "Witaj w Open Aqua" + subtitle
/// - Spacer pushes auth buttons to bottom area
/// - Email (primary filled) + Google (outlined) buttons
/// - Terms footer at very bottom
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.localeProvider,
    required this.themeProvider,
  });

  final LocaleProvider localeProvider;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDarkMode(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Column(
        children: [
          // Hero photo section - edge-to-edge, ~45% of screen
          HeroImageSection(isDark: isDark),

          // Content section with horizontal padding
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  // Title
                  Text(
                    l10n.welcomeTitle,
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
                      l10n.welcomeSubtitle,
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

                  // Spacer pushes buttons to the bottom
                  const Spacer(),

                  // Auth buttons
                  AuthButtonsSection(
                    isDark: isDark,
                    onEmailPressed: () => _navigateToLogin(context),
                    onGooglePressed: () => _showGooglePlaceholder(context),
                  ),

                  const SizedBox(height: 24),

                  // Terms footer
                  TermsFooter(
                    isDark: isDark,
                    onTermsTapped: () {
                      // TODO: Open Terms of Service URL
                    },
                    onPrivacyTapped: () {
                      // TODO: Open Privacy Policy URL
                    },
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToLogin(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => LoginScreen(
          localeProvider: localeProvider,
          themeProvider: themeProvider,
        ),
      ),
    );
  }

  void _showGooglePlaceholder(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.googleLoginComingSoon),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
