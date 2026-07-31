// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ethiopian Airlines';

  @override
  String get appNameLine1 => 'Ethiopian';

  @override
  String get appNameLine2 => 'Airlines';

  @override
  String get tagline => 'The New Spirit of Africa';

  @override
  String get phoneStepTag => 'Step 1 of 2';

  @override
  String get phoneTitle => 'What\'s your number?';

  @override
  String get phoneDescription =>
      'We\'ll text you a verification code — this keeps your bookings and account secure.';

  @override
  String get phoneFieldLabel => 'Phone number';

  @override
  String get phonePlaceholder => '9XX XXX XXX';

  @override
  String get phoneHint =>
      'Enter without the leading 0 — we\'ve added the country code.';

  @override
  String get phoneCta => 'Send Verification Code';

  @override
  String get phoneOrContinue => 'OR CONTINUE WITH';

  @override
  String get phoneGoogle => 'Google';

  @override
  String get phoneFacebook => 'Facebook';

  @override
  String get phoneNoAccount => 'Don\'t have an account?';

  @override
  String get phoneSignUp => 'Sign up';

  @override
  String get phoneTermsPrefix => 'By continuing, you agree to our ';

  @override
  String get phoneTerms => 'Terms of Service';

  @override
  String get phoneTermsAnd => ' and ';

  @override
  String get phonePrivacy => 'Privacy Policy';
}
