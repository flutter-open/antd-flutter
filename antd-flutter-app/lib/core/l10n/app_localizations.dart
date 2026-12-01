import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'AntdFlutterApp'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In zh, this message translates to:
  /// **'首页'**
  String get navHome;

  /// No description provided for @navComponents.
  ///
  /// In zh, this message translates to:
  /// **'组件'**
  String get navComponents;

  /// No description provided for @navTheme.
  ///
  /// In zh, this message translates to:
  /// **'主题'**
  String get navTheme;

  /// No description provided for @navDesign.
  ///
  /// In zh, this message translates to:
  /// **'设计'**
  String get navDesign;

  /// No description provided for @navIssue.
  ///
  /// In zh, this message translates to:
  /// **'问题反馈'**
  String get navIssue;

  /// No description provided for @navSettings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get navSettings;

  /// No description provided for @privacyTitle.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get privacyTitle;

  /// No description provided for @privacySummary.
  ///
  /// In zh, this message translates to:
  /// **'本应用仅在本地存储您的偏好设置（语言/主题/窗口尺寸）；GitHub 个人令牌仅存储于设备安全存储，不上传任何服务器；网络请求仅用于您主动操作的 GitHub Issue 提交/查询；不包含任何统计埋点、广告 SDK、第三方数据收集。'**
  String get privacySummary;

  /// No description provided for @privacyAgree.
  ///
  /// In zh, this message translates to:
  /// **'同意并继续'**
  String get privacyAgree;

  /// No description provided for @privacyDisagree.
  ///
  /// In zh, this message translates to:
  /// **'不同意'**
  String get privacyDisagree;

  /// No description provided for @privacyDisagreeConfirm.
  ///
  /// In zh, this message translates to:
  /// **'不同意将无法使用本应用，确定退出吗？'**
  String get privacyDisagreeConfirm;

  /// No description provided for @privacyViewFull.
  ///
  /// In zh, this message translates to:
  /// **'查看完整政策'**
  String get privacyViewFull;

  /// No description provided for @homeHeroTag.
  ///
  /// In zh, this message translates to:
  /// **'Ant Design for Flutter'**
  String get homeHeroTag;

  /// No description provided for @homeHeroTitle.
  ///
  /// In zh, this message translates to:
  /// **'构建优雅的跨端界面'**
  String get homeHeroTitle;

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'antd_flutter_plus 组件库的展示与文档应用，支持主题定制、多语言、折叠屏与 Web 分包。'**
  String get homeHeroSubtitle;

  /// No description provided for @homeStart.
  ///
  /// In zh, this message translates to:
  /// **'开始使用'**
  String get homeStart;

  /// No description provided for @homeThemeConfig.
  ///
  /// In zh, this message translates to:
  /// **'主题配置'**
  String get homeThemeConfig;

  /// No description provided for @homeFeaturesTitle.
  ///
  /// In zh, this message translates to:
  /// **'核心特性'**
  String get homeFeaturesTitle;

  /// No description provided for @homeFeatureThemeTitle.
  ///
  /// In zh, this message translates to:
  /// **'主题系统'**
  String get homeFeatureThemeTitle;

  /// No description provided for @homeFeatureThemeDesc.
  ///
  /// In zh, this message translates to:
  /// **'基于 Seed Token 派生完整设计变量，支持明暗主题与实时预览。'**
  String get homeFeatureThemeDesc;

  /// No description provided for @homeFeatureComponentsTitle.
  ///
  /// In zh, this message translates to:
  /// **'组件丰富'**
  String get homeFeatureComponentsTitle;

  /// No description provided for @homeFeatureComponentsDesc.
  ///
  /// In zh, this message translates to:
  /// **'覆盖基础、布局、数据展示与反馈等场景的 Ant Design 风格组件。'**
  String get homeFeatureComponentsDesc;

  /// No description provided for @homeFeatureI18nTitle.
  ///
  /// In zh, this message translates to:
  /// **'多语言'**
  String get homeFeatureI18nTitle;

  /// No description provided for @homeFeatureI18nDesc.
  ///
  /// In zh, this message translates to:
  /// **'内置简体中文、繁体中文与英文，文案统一走 ARB 资源。'**
  String get homeFeatureI18nDesc;

  /// No description provided for @homeFeatureFoldTitle.
  ///
  /// In zh, this message translates to:
  /// **'折叠屏适配'**
  String get homeFeatureFoldTitle;

  /// No description provided for @homeFeatureFoldDesc.
  ///
  /// In zh, this message translates to:
  /// **'根据断点与折叠状态自动切换单双栏，兼容鸿蒙与桌面窗口。'**
  String get homeFeatureFoldDesc;

  /// No description provided for @homeFeatureWebTitle.
  ///
  /// In zh, this message translates to:
  /// **'Web 分包'**
  String get homeFeatureWebTitle;

  /// No description provided for @homeFeatureWebDesc.
  ///
  /// In zh, this message translates to:
  /// **'按页面延迟加载，降低首屏体积，提升 Web 端加载体验。'**
  String get homeFeatureWebDesc;

  /// No description provided for @homeFeatureSourceTitle.
  ///
  /// In zh, this message translates to:
  /// **'源码同步'**
  String get homeFeatureSourceTitle;

  /// No description provided for @homeFeatureSourceDesc.
  ///
  /// In zh, this message translates to:
  /// **'Demo 源码自动复制为资产并生成注册表，文档与示例始终一致。'**
  String get homeFeatureSourceDesc;

  /// No description provided for @homeQuickTitle.
  ///
  /// In zh, this message translates to:
  /// **'快速入口'**
  String get homeQuickTitle;

  /// No description provided for @homeQuickComponents.
  ///
  /// In zh, this message translates to:
  /// **'浏览组件'**
  String get homeQuickComponents;

  /// No description provided for @homeQuickComponentsDesc.
  ///
  /// In zh, this message translates to:
  /// **'查看全部组件与交互示例'**
  String get homeQuickComponentsDesc;

  /// No description provided for @homeQuickDesign.
  ///
  /// In zh, this message translates to:
  /// **'设计指南'**
  String get homeQuickDesign;

  /// No description provided for @homeQuickDesignDesc.
  ///
  /// In zh, this message translates to:
  /// **'颜色、字体、间距与阴影规范'**
  String get homeQuickDesignDesc;

  /// No description provided for @homeQuickIssue.
  ///
  /// In zh, this message translates to:
  /// **'问题反馈'**
  String get homeQuickIssue;

  /// No description provided for @homeQuickIssueDesc.
  ///
  /// In zh, this message translates to:
  /// **'提交缺陷或组件需求'**
  String get homeQuickIssueDesc;

  /// No description provided for @componentsSearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索组件'**
  String get componentsSearchHint;

  /// No description provided for @componentsTotal.
  ///
  /// In zh, this message translates to:
  /// **'共 {count} 个组件'**
  String componentsTotal(int count);

  /// No description provided for @componentsSelectHint.
  ///
  /// In zh, this message translates to:
  /// **'从左侧选择一个组件查看详情'**
  String get componentsSelectHint;

  /// No description provided for @componentsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'没有匹配的组件'**
  String get componentsEmpty;

  /// No description provided for @demoViewSource.
  ///
  /// In zh, this message translates to:
  /// **'查看源码'**
  String get demoViewSource;

  /// No description provided for @demoHideSource.
  ///
  /// In zh, this message translates to:
  /// **'收起源码'**
  String get demoHideSource;

  /// No description provided for @demoFullscreen.
  ///
  /// In zh, this message translates to:
  /// **'全屏'**
  String get demoFullscreen;

  /// No description provided for @demoCopyLink.
  ///
  /// In zh, this message translates to:
  /// **'复制链接'**
  String get demoCopyLink;

  /// No description provided for @demoLinkCopied.
  ///
  /// In zh, this message translates to:
  /// **'链接已复制'**
  String get demoLinkCopied;

  /// No description provided for @demoApiTitle.
  ///
  /// In zh, this message translates to:
  /// **'API'**
  String get demoApiTitle;

  /// No description provided for @demoNotFound.
  ///
  /// In zh, this message translates to:
  /// **'组件不存在'**
  String get demoNotFound;

  /// No description provided for @demoEmpty.
  ///
  /// In zh, this message translates to:
  /// **'该组件还没有 Demo'**
  String get demoEmpty;

  /// No description provided for @demoBackToList.
  ///
  /// In zh, this message translates to:
  /// **'返回组件列表'**
  String get demoBackToList;

  /// No description provided for @demoClose.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get demoClose;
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
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
