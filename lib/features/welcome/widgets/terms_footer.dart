import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Terms of Service and Privacy Policy footer for the Welcome screen.
///
/// Displays a text paragraph with tappable links for the Terms of Service
/// and Privacy Policy. Links are styled in the primary color.
class TermsFooter extends StatelessWidget {
  /// Creates a [TermsFooter].
  const TermsFooter({
    super.key,
    required this.isDark,
    this.onTermsTapped,
    this.onPrivacyTapped,
  });

  /// Whether to use dark mode colors.
  final bool isDark;

  /// Callback when "Regulamin" is tapped.
  final VoidCallback? onTermsTapped;

  /// Callback when "Polityk\u0119 Prywatno\u015bci" is tapped.
  final VoidCallback? onPrivacyTapped;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final linkColor = AppColors.primary;

    final baseStyle = GoogleFonts.poppins(
      fontSize: 12,
      color: secondaryColor,
      height: 1.5,
    );

    final linkStyle = baseStyle.copyWith(
      color: linkColor,
      fontWeight: FontWeight.w500,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: baseStyle,
          children: [
            TextSpan(text: l10n.termsPrefix),
            TextSpan(
              text: l10n.termsOfService,
              style: linkStyle,
              recognizer: TapGestureRecognizer()..onTap = onTermsTapped,
            ),
            TextSpan(text: l10n.termsAnd),
            TextSpan(
              text: l10n.privacyPolicy,
              style: linkStyle,
              recognizer: TapGestureRecognizer()..onTap = onPrivacyTapped,
            ),
          ],
        ),
      ),
    );
  }
}
