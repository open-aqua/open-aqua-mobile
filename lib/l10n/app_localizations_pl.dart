// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Open Aqua';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get onboardingTitle1 => 'Twoje akwarium pod kontrolą';

  @override
  String get onboardingSubtitle1 =>
      'Monitoruj parametry wody w czasie rzeczywistym i zadbaj o zdrowie swoich mieszkańców';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingTitle2 => 'Dołącz do świata akwarystyki';

  @override
  String get onboardingSubtitle2 =>
      'Zarządzaj swoimi akwariami, śledź parametry i odkrywaj nowe gatunki';

  @override
  String get onboardingGetStarted => 'Rozpocznij';

  @override
  String get welcomeTitle => 'Witaj w Open Aqua';

  @override
  String get welcomeSubtitle =>
      'Zaloguj się aby zarządzać swoimi akwariami i monitorować parametry wody';

  @override
  String get continueWithEmail => 'Kontynuuj z Email';

  @override
  String get continueWithGoogle => 'Kontynuuj z Google';

  @override
  String get googleLoginComingSoon => 'Logowanie Google - wkrótce dostępne';

  @override
  String get termsPrefix => 'Rejestrując się akceptujesz ';

  @override
  String get termsOfService => 'Regulamin';

  @override
  String get termsAnd => ' i ';

  @override
  String get privacyPolicy => 'Politykę Prywatności';

  @override
  String get loginTitle => 'Logowanie';

  @override
  String get loginPlaceholderTitle => 'Ekran logowania';

  @override
  String get loginPlaceholderSubtitle =>
      'Formularz logowania zostanie dodany w kolejnej iteracji';
}
