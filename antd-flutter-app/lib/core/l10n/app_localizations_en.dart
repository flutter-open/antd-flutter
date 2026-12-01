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

  @override
  String get homeHeroTag => 'Ant Design for Flutter';

  @override
  String get homeHeroTitle => 'Build elegant cross-platform interfaces';

  @override
  String get homeHeroSubtitle =>
      'A showcase and documentation app for antd_flutter_plus, covering theming, localization, foldables and web code splitting.';

  @override
  String get homeStart => 'Get started';

  @override
  String get homeThemeConfig => 'Theme settings';

  @override
  String get homeFeaturesTitle => 'Highlights';

  @override
  String get homeFeatureThemeTitle => 'Design tokens';

  @override
  String get homeFeatureThemeDesc =>
      'Seed tokens derive the full design system, with light/dark themes and live preview.';

  @override
  String get homeFeatureComponentsTitle => 'Rich components';

  @override
  String get homeFeatureComponentsDesc =>
      'Ant Design styled components for basics, layout, data display and feedback.';

  @override
  String get homeFeatureI18nTitle => 'Localization';

  @override
  String get homeFeatureI18nDesc =>
      'Simplified Chinese, Traditional Chinese and English, powered by ARB resources.';

  @override
  String get homeFeatureFoldTitle => 'Foldable ready';

  @override
  String get homeFeatureFoldDesc =>
      'Breakpoints and fold state switch between single and split layouts.';

  @override
  String get homeFeatureWebTitle => 'Web code splitting';

  @override
  String get homeFeatureWebDesc =>
      'Deferred page loading keeps the first screen small and fast.';

  @override
  String get homeFeatureSourceTitle => 'Source sync';

  @override
  String get homeFeatureSourceDesc =>
      'Demo sources are copied as assets and the registry is generated automatically.';

  @override
  String get homeQuickTitle => 'Quick links';

  @override
  String get homeQuickComponents => 'Browse components';

  @override
  String get homeQuickComponentsDesc =>
      'Explore every component and interaction';

  @override
  String get homeQuickDesign => 'Design guide';

  @override
  String get homeQuickDesignDesc => 'Colors, typography, spacing and shadows';

  @override
  String get homeQuickIssue => 'Report an issue';

  @override
  String get homeQuickIssueDesc => 'File a bug or request a component';

  @override
  String get componentsSearchHint => 'Search components';

  @override
  String componentsTotal(int count) {
    return '$count components';
  }

  @override
  String get componentsSelectHint =>
      'Select a component on the left to view details';

  @override
  String get componentsEmpty => 'No matching components';

  @override
  String get demoViewSource => 'View source';

  @override
  String get demoHideSource => 'Hide source';

  @override
  String get demoFullscreen => 'Fullscreen';

  @override
  String get demoCopyLink => 'Copy link';

  @override
  String get demoLinkCopied => 'Link copied';

  @override
  String get demoApiTitle => 'API';

  @override
  String get demoNotFound => 'Component not found';

  @override
  String get demoEmpty => 'No demos yet';

  @override
  String get demoBackToList => 'Back to components';

  @override
  String get demoClose => 'Close';
}
