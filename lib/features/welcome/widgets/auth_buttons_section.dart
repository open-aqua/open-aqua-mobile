import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Authentication buttons for the Welcome screen.
///
/// Matches the mockup layout:
/// - "Continue With Email" - primary filled, no icon, just text
/// - "Continue with Google" - white/surface filled with border, Google "G" icon
///
/// Both buttons: height 56px, borderRadius 26px (pill-shaped), spacing 16px.
class AuthButtonsSection extends StatelessWidget {
  const AuthButtonsSection({
    super.key,
    required this.onEmailPressed,
    required this.onGooglePressed,
    required this.isDark,
  });

  final VoidCallback onEmailPressed;
  final VoidCallback onGooglePressed;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        // Email button - primary filled, text only (no icon, matching mockup)
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: onEmailPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(l10n.continueWithEmail),
          ),
        ),

        const SizedBox(height: 16),

        // Google button - surface filled with border
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: onGooglePressed,
            style: OutlinedButton.styleFrom(
              backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
              foregroundColor: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              side: BorderSide(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Google "G" icon with brand colors
                _buildGoogleIcon(),
                const SizedBox(width: 12),
                Text(l10n.continueWithGoogle),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Google "G" logo approximation using colored text.
  Widget _buildGoogleIcon() {
    return SizedBox(
      width: 22,
      height: 22,
      child: Center(
        child: Text(
          'G',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF4285F4), // Google blue
          ),
        ),
      ),
    );
  }
}
