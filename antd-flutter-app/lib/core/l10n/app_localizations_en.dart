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

  @override
  String get themeEditorTitle => 'Theme Editor';

  @override
  String get themeEditorSubtitle =>
      'Edit seed tokens; changes apply to the global theme and preview instantly.';

  @override
  String get themeEditorGlobal => 'Global';

  @override
  String get themeEditorTabColor => 'Color';

  @override
  String get themeEditorTabSize => 'Size';

  @override
  String get themeEditorTabStyle => 'Style';

  @override
  String get themeEditorColorPrimary => 'Brand Color';

  @override
  String get themeEditorColorSuccess => 'Success Color';

  @override
  String get themeEditorColorWarning => 'Warning Color';

  @override
  String get themeEditorColorError => 'Error Color';

  @override
  String get themeEditorColorInfo => 'Info Color';

  @override
  String get themeEditorColorLink => 'Link Color';

  @override
  String get themeEditorColorTextBase => 'Text Base';

  @override
  String get themeEditorColorBgBase => 'Background Base';

  @override
  String get themeEditorFontSize => 'Font Size';

  @override
  String get themeEditorBorderRadius => 'Border Radius';

  @override
  String get themeEditorControlHeight => 'Control Height';

  @override
  String get themeEditorSizeUnit => 'Size Unit';

  @override
  String get themeEditorLineWidth => 'Line Width';

  @override
  String get themeEditorWireframe => 'Wireframe';

  @override
  String get themeEditorFontFamily => 'Font Family';

  @override
  String get themeEditorReset => 'Reset';

  @override
  String get themeEditorExport => 'Export';

  @override
  String get themeEditorExportTitle => 'Export theme config';

  @override
  String get themeEditorExportHint =>
      'The JSON below matches AntSeedToken fields and can be passed to ConfigProvider.';

  @override
  String get themeEditorCopyJson => 'Copy JSON';

  @override
  String get themeEditorCopied => 'Copied to clipboard';

  @override
  String get themeEditorPreview => 'Preview';

  @override
  String get themeEditorLight => 'Light';

  @override
  String get themeEditorDark => 'Dark';

  @override
  String get themeEditorPreviewCard => 'Components';

  @override
  String get themeEditorPreviewParagraph =>
      'Sample text for previewing font size, line height and text color.';

  @override
  String get themeEditorPreviewForm => 'Form & Feedback';

  @override
  String get themeEditorPreviewInput => 'Type something';

  @override
  String get themeEditorPreviewSwitch => 'Switch';

  @override
  String get themeEditorPreviewAlert =>
      'Saved. The theme is applied instantly.';

  @override
  String get themeEditorColorShadow => 'Shadow Color';

  @override
  String get themeEditorFocusOutline => 'Focus Outline';

  @override
  String get designTitle => 'Design Guide';

  @override
  String get designNavPrinciples => 'Principles';

  @override
  String get designNavColor => 'Color';

  @override
  String get designNavTypography => 'Typography';

  @override
  String get designNavSpacing => 'Spacing';

  @override
  String get designNavShadow => 'Shadow';

  @override
  String get designPrincipleNaturalTitle => 'Natural';

  @override
  String get designPrincipleNaturalDesc =>
      'Follow intuition and real-world mappings so the interface feels natural and predictable.';

  @override
  String get designPrincipleCertaintyTitle => 'Certainty';

  @override
  String get designPrincipleCertaintyDesc =>
      'Every element has a clear purpose and feedback, reducing guesswork.';

  @override
  String get designPrincipleMeaningfulTitle => 'Meaningful';

  @override
  String get designPrincipleMeaningfulDesc =>
      'Design serves business goals and makes the value of each action visible.';

  @override
  String get designPrincipleGrowthTitle => 'Growth';

  @override
  String get designPrincipleGrowthDesc =>
      'Designed to extend; components and guidelines evolve with the product.';

  @override
  String get designColorBrand => 'Brand colors';

  @override
  String get designColorNeutral => 'Neutral colors';

  @override
  String get designColorCopied => 'Color copied';

  @override
  String get designBody => 'Body';

  @override
  String get designSecondary => 'Secondary';

  @override
  String get designShadowCard => 'Card shadow';

  @override
  String get designShadowPrimary => 'Primary shadow';

  @override
  String get designShadowSecondary => 'Secondary shadow';

  @override
  String get issueTitle => 'Feedback';

  @override
  String get issueSubtitle =>
      'Report component issues and suggestions on GitHub. Maintainers will follow up after submission.';

  @override
  String get issueCreate => 'New issue';

  @override
  String get issueFilterAll => 'All components';

  @override
  String get issueCountsLoading => 'Counting…';

  @override
  String get issueCountsFailed => 'Count failed';

  @override
  String issueCounts(int open, int closed) {
    return '$open open · $closed closed';
  }

  @override
  String get issueRefresh => 'Refresh';

  @override
  String get issueOpen => 'Open';

  @override
  String get issueClosed => 'Closed';

  @override
  String issueMeta(String user, String date, int comments) {
    return '$user · $date · $comments comments';
  }

  @override
  String get issueEmpty => 'No issues yet';

  @override
  String get issueLoadFailed => 'Failed to load issues';

  @override
  String get issueRetry => 'Retry';

  @override
  String get issueErrorUnauthorized =>
      'Authentication failed. Check that your GitHub token is valid.';

  @override
  String get issueErrorRateLimited =>
      'Too many requests. Please try again later.';

  @override
  String get issueErrorNetwork =>
      'Network error. Check your connection and retry.';

  @override
  String get issueTokenTitle => 'Set GitHub token';

  @override
  String get issueTokenHint =>
      'The personal access token is stored only in this device’s secure storage and is used to create issues.';

  @override
  String get issueTokenPlaceholder => 'ghp_xxx';

  @override
  String get issueTokenScopeHint =>
      'Requires the public_repo scope to create issues in a public repository.';

  @override
  String get issueTokenSave => 'Save';

  @override
  String get issueTokenRequired => 'A token is required to create an issue.';

  @override
  String issueDetailMeta(String user, String date, int comments) {
    return 'Opened by $user on $date · $comments comments';
  }

  @override
  String get issueOpenInGithub => 'Open on GitHub';

  @override
  String get issueBodyTitle => 'Description';

  @override
  String get issueBodyEmpty => 'No description provided';

  @override
  String issueCommentsTitle(int count) {
    return 'Comments ($count)';
  }

  @override
  String get issueCommentsEmpty => 'No comments yet';

  @override
  String issueTitlePreview(String component, String summary) {
    return '[$component] $summary';
  }

  @override
  String get issueTitlePreviewEmpty => 'Select a component and enter a title';

  @override
  String get issueFormComponent => 'Component';

  @override
  String get issueFormTitle => 'Title';

  @override
  String get issueFormTitleHint => 'Briefly describe the problem';

  @override
  String get issueFormBody => 'Details';

  @override
  String get issueFormBodyHint =>
      'Steps to reproduce, expected result, actual result.';

  @override
  String get issueFormLabelHint =>
      'Labels comp:<component> and type:bug are added automatically.';

  @override
  String get issueFormRequired => 'Please complete all fields.';

  @override
  String get issueCancel => 'Cancel';

  @override
  String get issueSubmit => 'Submit';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle =>
      'Adjust appearance, language, window and GitHub connection.';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeMode => 'Theme mode';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhTw => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get settingsDesktop => 'Desktop';

  @override
  String get settingsWindowSize => 'Window size';

  @override
  String get settingsPresetCompact => 'Compact';

  @override
  String get settingsPresetDefault => 'Default';

  @override
  String get settingsPresetWide => 'Wide';

  @override
  String get settingsPresetFit => 'Fit screen';

  @override
  String get settingsRememberWindow => 'Remember window size';

  @override
  String get settingsCurrentSize => 'Current size';

  @override
  String get settingsRefreshSize => 'Refresh size';

  @override
  String get settingsGithub => 'GitHub';

  @override
  String get settingsTokenConfigured => 'Personal access token configured';

  @override
  String get settingsTokenMissing => 'No personal access token configured';

  @override
  String get settingsTokenLink => 'Create token';

  @override
  String get settingsTokenClear => 'Clear';

  @override
  String get settingsTokenSaved => 'Token saved';

  @override
  String get settingsTokenCleared => 'Token cleared';

  @override
  String get settingsSave => 'Save';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsVersion => 'App version';

  @override
  String get settingsAntdVersion => 'antd_flutter_plus version';

  @override
  String get settingsComponentCount => 'Components';

  @override
  String get settingsRepo => 'Repository';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsView => 'View';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get upgradeCheck => 'Check for updates';

  @override
  String get upgradeLatest => 'You are up to date';

  @override
  String upgradeNewVersion(String version) {
    return 'New version $version';
  }

  @override
  String get upgradeNoNotes => 'No release notes provided.';

  @override
  String get upgradeGoRelease => 'Download on GitHub';

  @override
  String get upgradeDownload => 'Download update';

  @override
  String upgradeDownloading(int percent, String received, String total) {
    return 'Downloading $percent% · $received / $total MB';
  }

  @override
  String get upgradeInstall => 'Install update';

  @override
  String get deferredLoading => 'Loading page…';

  @override
  String get deferredFailed => 'Failed to load page';

  @override
  String get deferredFailedHint =>
      'Check your network and try again, or refresh the page.';

  @override
  String get deferredRetry => 'Retry';

  @override
  String get demoWhenToUse => 'When to Use';

  @override
  String get deferredReload => 'Reload page';

  @override
  String get demoCodeDemos => 'Code Demos';

  @override
  String get devicePreviewExit => 'Exit preview';

  @override
  String get devicePreviewEnter => 'Mobile preview';
}
