import 'package:flutter/material.dart';

/// Manages the application theme mode (light / dark / system).
///
/// Notifies listeners when the theme changes so the widget tree rebuilds.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  /// The current [ThemeMode].
  ThemeMode get themeMode => _themeMode;

  /// Whether the app is in dark mode (resolves [ThemeMode.system] via
  /// the provided [BuildContext]).
  bool isDarkMode(BuildContext context) {
    if (_themeMode == ThemeMode.system) {
      return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  /// Toggles between light and dark mode.
  void toggleTheme(BuildContext context) {
    final currentlyDark = isDarkMode(context);
    _themeMode = currentlyDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  /// Sets the theme mode explicitly.
  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }
}
