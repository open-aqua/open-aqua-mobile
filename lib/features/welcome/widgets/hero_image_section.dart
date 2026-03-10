import 'package:flutter/material.dart';

/// Hero image section for the Welcome screen.
///
/// Displays the coral reef photo edge-to-edge (~45% of screen height)
/// with a dark gradient overlay (darker at top and bottom) matching
/// the mockup style. The bottom gradient fades into the background color.
class HeroImageSection extends StatelessWidget {
  /// Creates a [HeroImageSection].
  const HeroImageSection({
    super.key,
    required this.isDark,
  });

  /// Whether to use dark mode colors.
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        isDark ? const Color(0xFF0A0E21) : Colors.white;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return SizedBox(
      width: double.infinity,
      height: screenHeight * 0.45,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Actual photo - edge-to-edge, cover fit
          Image.asset(
            'assets/images/onboarding/coral-1024x768.jpg',
            fit: BoxFit.cover,
          ),

          // Dark overlay gradient - darkens the image from top and bottom
          // like in the mockup (concert photo has dark vignette feel)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: isDark ? 0.4 : 0.15),
                  Colors.black.withValues(alpha: isDark ? 0.1 : 0.0),
                  Colors.black.withValues(alpha: isDark ? 0.15 : 0.05),
                  backgroundColor.withValues(alpha: 0.8),
                  backgroundColor,
                ],
                stops: const [0.0, 0.3, 0.6, 0.85, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
