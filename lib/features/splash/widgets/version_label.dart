import 'package:flutter/material.dart';

/// Displays the application version string at the bottom of the splash screen.
///
/// Fades in using the provided [animation]. The [label] should be a
/// pre-localized string (e.g. "Version 1.0.0") passed from the parent widget,
/// because this widget is rendered inside a [FadeTransition] and may not
/// have reliable access to [BuildContext] for localization.
class VersionLabel extends StatelessWidget {
  /// Creates a [VersionLabel].
  const VersionLabel({
    super.key,
    required this.animation,
    required this.label,
  });

  /// The driving animation for the fade-in effect.
  final Animation<double> animation;

  /// The pre-localized version label string to display.
  final String label;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 14,
            ),
      ),
    );
  }
}
