import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('en'),
  ];

  /// Full product name
  ///
  /// In en, this message translates to:
  /// **'Ethiopian Airlines'**
  String get appName;

  /// No description provided for @appNameLine1.
  ///
  /// In en, this message translates to:
  /// **'Ethiopian'**
  String get appNameLine1;

  /// No description provided for @appNameLine2.
  ///
  /// In en, this message translates to:
  /// **'Airlines'**
  String get appNameLine2;

  /// Splash and brand tagline
  ///
  /// In en, this message translates to:
  /// **'The New Spirit of Africa'**
  String get tagline;

  /// No description provided for @phoneStepTag.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2'**
  String get phoneStepTag;

  /// No description provided for @phoneTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your number?'**
  String get phoneTitle;

  /// No description provided for @phoneDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ll text you a verification code — this keeps your bookings and account secure.'**
  String get phoneDescription;

  /// No description provided for @phoneFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneFieldLabel;

  /// No description provided for @phonePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'9XX XXX XXX'**
  String get phonePlaceholder;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'Enter without the leading 0 — we\'ve added the country code.'**
  String get phoneHint;

  /// No description provided for @phoneCta.
  ///
  /// In en, this message translates to:
  /// **'Send Verification Code'**
  String get phoneCta;

  /// No description provided for @phoneOrContinue.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get phoneOrContinue;

  /// No description provided for @phoneGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get phoneGoogle;

  /// No description provided for @phoneFacebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get phoneFacebook;

  /// No description provided for @phoneNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get phoneNoAccount;

  /// No description provided for @phoneSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get phoneSignUp;

  /// No description provided for @phoneTermsPrefix.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our '**
  String get phoneTermsPrefix;

  /// No description provided for @phoneTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get phoneTerms;

  /// No description provided for @phoneTermsAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get phoneTermsAnd;

  /// No description provided for @phonePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get phonePrivacy;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['am', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
