// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Open Aqua';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get onboardingTitle1 => 'Your aquarium under control';

  @override
  String get onboardingSubtitle1 =>
      'Monitor water parameters in real time and take care of your inhabitants\' health';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingTitle2 => 'Join the world of aquaristics';

  @override
  String get onboardingSubtitle2 =>
      'Manage your aquariums, track parameters, and discover new species';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get welcomeTitle => 'Welcome to Open Aqua';

  @override
  String get welcomeSubtitle =>
      'Sign in to manage your aquariums and monitor water parameters';

  @override
  String get continueWithEmail => 'Continue with Email';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get googleLoginComingSoon => 'Google login - coming soon';

  @override
  String get termsPrefix => 'By signing up you accept the ';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get termsAnd => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get loginTitle => 'Login';

  @override
  String get loginPlaceholderTitle => 'Login screen';

  @override
  String get loginPlaceholderSubtitle =>
      'Login form will be added in the next iteration';
}
