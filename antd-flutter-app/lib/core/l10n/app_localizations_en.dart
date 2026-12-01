// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AntdFlutterApp';

  @override
  String get navHome => 'Home';

  @override
  String get navComponents => 'Components';

  @override
  String get navTheme => 'Theme';

  @override
  String get navDesign => 'Design';

  @override
  String get navIssue => 'Issues';

  @override
  String get navSettings => 'Settings';

  @override
  String get privacyTitle => 'Privacy Policy';

  @override
  String get privacySummary =>
      'This app stores your preferences (language/theme/window size) locally only. Your GitHub personal access token is kept in secure device storage and never uploaded. Network requests are made only for GitHub issue actions you initiate. No analytics, ads, or third-party data collection.';

  @override
  String get privacyAgree => 'Agree and continue';

  @override
  String get privacyDisagree => 'Disagree';

  @override
  String get privacyDisagreeConfirm =>
      'The app cannot be used without agreement. Exit now?';

  @override
  String get privacyViewFull => 'View full policy';
}
