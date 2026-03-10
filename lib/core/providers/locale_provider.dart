import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Manages the application locale.
///
/// Defaults to Polish (`pl`) as the primary language.
/// Notifies listeners when the locale changes.
class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('pl');

  /// The current active [Locale].
  Locale get locale => _locale;

  /// All locales supported by the application.
  ///
  /// Delegates to the generated [AppLocalizations.supportedLocales].
  List<Locale> get supportedLocales => AppLocalizations.supportedLocales;

  /// Updates the locale to [newLocale] and notifies listeners.
  void setLocale(Locale newLocale) {
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
  }
}
