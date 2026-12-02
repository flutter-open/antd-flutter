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

  /// No description provided for @themeEditorTitle.
  ///
  /// In zh, this message translates to:
  /// **'主题编辑器'**
  String get themeEditorTitle;

  /// No description provided for @themeEditorSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑 Seed Token，实时作用于全局主题与预览区。'**
  String get themeEditorSubtitle;

  /// No description provided for @themeEditorGlobal.
  ///
  /// In zh, this message translates to:
  /// **'全局'**
  String get themeEditorGlobal;

  /// No description provided for @themeEditorTabColor.
  ///
  /// In zh, this message translates to:
  /// **'色彩'**
  String get themeEditorTabColor;

  /// No description provided for @themeEditorTabSize.
  ///
  /// In zh, this message translates to:
  /// **'尺寸'**
  String get themeEditorTabSize;

  /// No description provided for @themeEditorTabStyle.
  ///
  /// In zh, this message translates to:
  /// **'风格'**
  String get themeEditorTabStyle;

  /// No description provided for @themeEditorColorPrimary.
  ///
  /// In zh, this message translates to:
  /// **'品牌色'**
  String get themeEditorColorPrimary;

  /// No description provided for @themeEditorColorSuccess.
  ///
  /// In zh, this message translates to:
  /// **'成功色'**
  String get themeEditorColorSuccess;

  /// No description provided for @themeEditorColorWarning.
  ///
  /// In zh, this message translates to:
  /// **'警告色'**
  String get themeEditorColorWarning;

  /// No description provided for @themeEditorColorError.
  ///
  /// In zh, this message translates to:
  /// **'错误色'**
  String get themeEditorColorError;

  /// No description provided for @themeEditorColorInfo.
  ///
  /// In zh, this message translates to:
  /// **'信息色'**
  String get themeEditorColorInfo;

  /// No description provided for @themeEditorColorLink.
  ///
  /// In zh, this message translates to:
  /// **'链接色'**
  String get themeEditorColorLink;

  /// No description provided for @themeEditorColorTextBase.
  ///
  /// In zh, this message translates to:
  /// **'文本基色'**
  String get themeEditorColorTextBase;

  /// No description provided for @themeEditorColorBgBase.
  ///
  /// In zh, this message translates to:
  /// **'背景基色'**
  String get themeEditorColorBgBase;

  /// No description provided for @themeEditorFontSize.
  ///
  /// In zh, this message translates to:
  /// **'基础字号'**
  String get themeEditorFontSize;

  /// No description provided for @themeEditorBorderRadius.
  ///
  /// In zh, this message translates to:
  /// **'基础圆角'**
  String get themeEditorBorderRadius;

  /// No description provided for @themeEditorControlHeight.
  ///
  /// In zh, this message translates to:
  /// **'控件高度'**
  String get themeEditorControlHeight;

  /// No description provided for @themeEditorSizeUnit.
  ///
  /// In zh, this message translates to:
  /// **'尺寸单元'**
  String get themeEditorSizeUnit;

  /// No description provided for @themeEditorLineWidth.
  ///
  /// In zh, this message translates to:
  /// **'线宽'**
  String get themeEditorLineWidth;

  /// No description provided for @themeEditorWireframe.
  ///
  /// In zh, this message translates to:
  /// **'线框风格'**
  String get themeEditorWireframe;

  /// No description provided for @themeEditorFontFamily.
  ///
  /// In zh, this message translates to:
  /// **'字体族'**
  String get themeEditorFontFamily;

  /// No description provided for @themeEditorReset.
  ///
  /// In zh, this message translates to:
  /// **'重置'**
  String get themeEditorReset;

  /// No description provided for @themeEditorExport.
  ///
  /// In zh, this message translates to:
  /// **'导出配置'**
  String get themeEditorExport;

  /// No description provided for @themeEditorExportTitle.
  ///
  /// In zh, this message translates to:
  /// **'导出主题配置'**
  String get themeEditorExportTitle;

  /// No description provided for @themeEditorExportHint.
  ///
  /// In zh, this message translates to:
  /// **'以下 JSON 与 AntSeedToken 字段一致，可直接用于 ConfigProvider。'**
  String get themeEditorExportHint;

  /// No description provided for @themeEditorCopyJson.
  ///
  /// In zh, this message translates to:
  /// **'复制 JSON'**
  String get themeEditorCopyJson;

  /// No description provided for @themeEditorCopied.
  ///
  /// In zh, this message translates to:
  /// **'已复制到剪贴板'**
  String get themeEditorCopied;

  /// No description provided for @themeEditorPreview.
  ///
  /// In zh, this message translates to:
  /// **'预览'**
  String get themeEditorPreview;

  /// No description provided for @themeEditorLight.
  ///
  /// In zh, this message translates to:
  /// **'亮色'**
  String get themeEditorLight;

  /// No description provided for @themeEditorDark.
  ///
  /// In zh, this message translates to:
  /// **'暗色'**
  String get themeEditorDark;

  /// No description provided for @themeEditorPreviewCard.
  ///
  /// In zh, this message translates to:
  /// **'组件预览'**
  String get themeEditorPreviewCard;

  /// No description provided for @themeEditorPreviewParagraph.
  ///
  /// In zh, this message translates to:
  /// **'这是一段用于预览字号、行高与文本颜色的示例文字。'**
  String get themeEditorPreviewParagraph;

  /// No description provided for @themeEditorPreviewForm.
  ///
  /// In zh, this message translates to:
  /// **'表单与反馈'**
  String get themeEditorPreviewForm;

  /// No description provided for @themeEditorPreviewInput.
  ///
  /// In zh, this message translates to:
  /// **'请输入内容'**
  String get themeEditorPreviewInput;

  /// No description provided for @themeEditorPreviewSwitch.
  ///
  /// In zh, this message translates to:
  /// **'开关'**
  String get themeEditorPreviewSwitch;

  /// No description provided for @themeEditorPreviewAlert.
  ///
  /// In zh, this message translates to:
  /// **'操作成功，主题已即时生效。'**
  String get themeEditorPreviewAlert;

  /// No description provided for @themeEditorColorShadow.
  ///
  /// In zh, this message translates to:
  /// **'阴影色'**
  String get themeEditorColorShadow;

  /// No description provided for @themeEditorFocusOutline.
  ///
  /// In zh, this message translates to:
  /// **'聚焦描边'**
  String get themeEditorFocusOutline;

  /// No description provided for @designTitle.
  ///
  /// In zh, this message translates to:
  /// **'设计指南'**
  String get designTitle;

  /// No description provided for @designNavPrinciples.
  ///
  /// In zh, this message translates to:
  /// **'设计原则'**
  String get designNavPrinciples;

  /// No description provided for @designNavColor.
  ///
  /// In zh, this message translates to:
  /// **'色彩'**
  String get designNavColor;

  /// No description provided for @designNavTypography.
  ///
  /// In zh, this message translates to:
  /// **'字体'**
  String get designNavTypography;

  /// No description provided for @designNavSpacing.
  ///
  /// In zh, this message translates to:
  /// **'间距'**
  String get designNavSpacing;

  /// No description provided for @designNavShadow.
  ///
  /// In zh, this message translates to:
  /// **'阴影'**
  String get designNavShadow;

  /// No description provided for @designPrincipleNaturalTitle.
  ///
  /// In zh, this message translates to:
  /// **'自然'**
  String get designPrincipleNaturalTitle;

  /// No description provided for @designPrincipleNaturalDesc.
  ///
  /// In zh, this message translates to:
  /// **'遵循用户直觉与真实世界的映射，让界面自然、可预期。'**
  String get designPrincipleNaturalDesc;

  /// No description provided for @designPrincipleCertaintyTitle.
  ///
  /// In zh, this message translates to:
  /// **'确定性'**
  String get designPrincipleCertaintyTitle;

  /// No description provided for @designPrincipleCertaintyDesc.
  ///
  /// In zh, this message translates to:
  /// **'每个元素都有明确的目标与反馈，减少用户的猜测成本。'**
  String get designPrincipleCertaintyDesc;

  /// No description provided for @designPrincipleMeaningfulTitle.
  ///
  /// In zh, this message translates to:
  /// **'意义感'**
  String get designPrincipleMeaningfulTitle;

  /// No description provided for @designPrincipleMeaningfulDesc.
  ///
  /// In zh, this message translates to:
  /// **'设计服务于业务目标，让用户感知到每一步操作的价值。'**
  String get designPrincipleMeaningfulDesc;

  /// No description provided for @designPrincipleGrowthTitle.
  ///
  /// In zh, this message translates to:
  /// **'成长性'**
  String get designPrincipleGrowthTitle;

  /// No description provided for @designPrincipleGrowthDesc.
  ///
  /// In zh, this message translates to:
  /// **'为扩展而设计，组件与规范随业务持续演进。'**
  String get designPrincipleGrowthDesc;

  /// No description provided for @designColorBrand.
  ///
  /// In zh, this message translates to:
  /// **'品牌色'**
  String get designColorBrand;

  /// No description provided for @designColorNeutral.
  ///
  /// In zh, this message translates to:
  /// **'中性色'**
  String get designColorNeutral;

  /// No description provided for @designColorCopied.
  ///
  /// In zh, this message translates to:
  /// **'色值已复制'**
  String get designColorCopied;

  /// No description provided for @designBody.
  ///
  /// In zh, this message translates to:
  /// **'正文'**
  String get designBody;

  /// No description provided for @designSecondary.
  ///
  /// In zh, this message translates to:
  /// **'辅助文字'**
  String get designSecondary;

  /// No description provided for @designShadowCard.
  ///
  /// In zh, this message translates to:
  /// **'卡片阴影'**
  String get designShadowCard;

  /// No description provided for @designShadowPrimary.
  ///
  /// In zh, this message translates to:
  /// **'一级阴影'**
  String get designShadowPrimary;

  /// No description provided for @designShadowSecondary.
  ///
  /// In zh, this message translates to:
  /// **'二级阴影'**
  String get designShadowSecondary;

  /// No description provided for @issueTitle.
  ///
  /// In zh, this message translates to:
  /// **'问题反馈'**
  String get issueTitle;

  /// No description provided for @issueSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'在 GitHub 上反馈组件问题与建议，提交后由维护者跟进。'**
  String get issueSubtitle;

  /// No description provided for @issueCreate.
  ///
  /// In zh, this message translates to:
  /// **'提交 Issue'**
  String get issueCreate;

  /// No description provided for @issueFilterAll.
  ///
  /// In zh, this message translates to:
  /// **'全部组件'**
  String get issueFilterAll;

  /// No description provided for @issueCountsLoading.
  ///
  /// In zh, this message translates to:
  /// **'统计中…'**
  String get issueCountsLoading;

  /// No description provided for @issueCountsFailed.
  ///
  /// In zh, this message translates to:
  /// **'统计失败'**
  String get issueCountsFailed;

  ///
  ///
  /// In zh, this message translates to:
  /// **'共 {open} 个待处理 · {closed} 个已关闭'**
  String issueCounts(int open, int closed);

  /// No description provided for @issueRefresh.
  ///
  /// In zh, this message translates to:
  /// **'刷新'**
  String get issueRefresh;

  /// No description provided for @issueOpen.
  ///
  /// In zh, this message translates to:
  /// **'待处理'**
  String get issueOpen;

  /// No description provided for @issueClosed.
  ///
  /// In zh, this message translates to:
  /// **'已关闭'**
  String get issueClosed;

  ///
  ///
  /// In zh, this message translates to:
  /// **'{user} · {date} · {comments} 条评论'**
  String issueMeta(String user, String date, int comments);

  /// No description provided for @issueEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无 Issue'**
  String get issueEmpty;

  /// No description provided for @issueLoadFailed.
  ///
  /// In zh, this message translates to:
  /// **'Issue 加载失败'**
  String get issueLoadFailed;

  /// No description provided for @issueRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get issueRetry;

  /// No description provided for @issueErrorUnauthorized.
  ///
  /// In zh, this message translates to:
  /// **'认证失败，请检查 GitHub Token 是否有效。'**
  String get issueErrorUnauthorized;

  /// No description provided for @issueErrorRateLimited.
  ///
  /// In zh, this message translates to:
  /// **'请求过于频繁，请稍后再试。'**
  String get issueErrorRateLimited;

  /// No description provided for @issueErrorNetwork.
  ///
  /// In zh, this message translates to:
  /// **'网络异常，请检查连接后重试。'**
  String get issueErrorNetwork;

  /// No description provided for @issueTokenTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置 GitHub Token'**
  String get issueTokenTitle;

  /// No description provided for @issueTokenHint.
  ///
  /// In zh, this message translates to:
  /// **'Personal Access Token 仅保存在本机安全存储，用于创建 Issue。'**
  String get issueTokenHint;

  /// No description provided for @issueTokenPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'ghp_xxx'**
  String get issueTokenPlaceholder;

  /// No description provided for @issueTokenScopeHint.
  ///
  /// In zh, this message translates to:
  /// **'需要 public_repo 权限（公开仓库可提交 Issue）。'**
  String get issueTokenScopeHint;

  /// No description provided for @issueTokenSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get issueTokenSave;

  /// No description provided for @issueTokenRequired.
  ///
  /// In zh, this message translates to:
  /// **'创建 Issue 需要先设置 Token。'**
  String get issueTokenRequired;

  ///
  ///
  /// In zh, this message translates to:
  /// **'{user} 创建于 {date} · {comments} 条评论'**
  String issueDetailMeta(String user, String date, int comments);

  /// No description provided for @issueOpenInGithub.
  ///
  /// In zh, this message translates to:
  /// **'在 GitHub 打开'**
  String get issueOpenInGithub;

  /// No description provided for @issueBodyTitle.
  ///
  /// In zh, this message translates to:
  /// **'问题描述'**
  String get issueBodyTitle;

  /// No description provided for @issueBodyEmpty.
  ///
  /// In zh, this message translates to:
  /// **'未提供描述'**
  String get issueBodyEmpty;

  ///
  ///
  /// In zh, this message translates to:
  /// **'评论（{count}）'**
  String issueCommentsTitle(int count);

  /// No description provided for @issueCommentsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无评论'**
  String get issueCommentsEmpty;

  ///
  ///
  /// In zh, this message translates to:
  /// **'[{component}] {summary}'**
  String issueTitlePreview(String component, String summary);

  /// No description provided for @issueTitlePreviewEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请选择组件并填写标题'**
  String get issueTitlePreviewEmpty;

  /// No description provided for @issueFormComponent.
  ///
  /// In zh, this message translates to:
  /// **'所属组件'**
  String get issueFormComponent;

  /// No description provided for @issueFormTitle.
  ///
  /// In zh, this message translates to:
  /// **'问题标题'**
  String get issueFormTitle;

  /// No description provided for @issueFormTitleHint.
  ///
  /// In zh, this message translates to:
  /// **'简要描述问题'**
  String get issueFormTitleHint;

  /// No description provided for @issueFormBody.
  ///
  /// In zh, this message translates to:
  /// **'问题详情'**
  String get issueFormBody;

  /// No description provided for @issueFormBodyHint.
  ///
  /// In zh, this message translates to:
  /// **'复现步骤、期望结果、实际结果。'**
  String get issueFormBodyHint;

  /// No description provided for @issueFormLabelHint.
  ///
  /// In zh, this message translates to:
  /// **'将自动附加 comp:<组件> 与 type:bug 标签。'**
  String get issueFormLabelHint;

  /// No description provided for @issueFormRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写完整信息。'**
  String get issueFormRequired;

  /// No description provided for @issueCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get issueCancel;

  /// No description provided for @issueSubmit.
  ///
  /// In zh, this message translates to:
  /// **'提交'**
  String get issueSubmit;

  /// No description provided for @settingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'调整外观、语言、窗口与 GitHub 连接。'**
  String get settingsSubtitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In zh, this message translates to:
  /// **'外观'**
  String get settingsAppearance;

  /// No description provided for @settingsThemeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get settingsThemeMode;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeSystem;

  /// No description provided for @settingsLanguage.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get languageSystem;

  /// No description provided for @languageZh.
  ///
  /// In zh, this message translates to:
  /// **'简体中文'**
  String get languageZh;

  /// No description provided for @languageZhTw.
  ///
  /// In zh, this message translates to:
  /// **'繁體中文'**
  String get languageZhTw;

  /// No description provided for @languageEn.
  ///
  /// In zh, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @settingsDesktop.
  ///
  /// In zh, this message translates to:
  /// **'桌面'**
  String get settingsDesktop;

  /// No description provided for @settingsWindowSize.
  ///
  /// In zh, this message translates to:
  /// **'窗口尺寸'**
  String get settingsWindowSize;

  /// No description provided for @settingsPresetCompact.
  ///
  /// In zh, this message translates to:
  /// **'紧凑'**
  String get settingsPresetCompact;

  /// No description provided for @settingsPresetDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get settingsPresetDefault;

  /// No description provided for @settingsPresetWide.
  ///
  /// In zh, this message translates to:
  /// **'宽屏'**
  String get settingsPresetWide;

  /// No description provided for @settingsPresetFit.
  ///
  /// In zh, this message translates to:
  /// **'适应屏幕'**
  String get settingsPresetFit;

  /// No description provided for @settingsRememberWindow.
  ///
  /// In zh, this message translates to:
  /// **'记住窗口大小'**
  String get settingsRememberWindow;

  /// No description provided for @settingsCurrentSize.
  ///
  /// In zh, this message translates to:
  /// **'当前尺寸'**
  String get settingsCurrentSize;

  /// No description provided for @settingsRefreshSize.
  ///
  /// In zh, this message translates to:
  /// **'刷新尺寸'**
  String get settingsRefreshSize;

  /// No description provided for @settingsGithub.
  ///
  /// In zh, this message translates to:
  /// **'GitHub'**
  String get settingsGithub;

  /// No description provided for @settingsTokenConfigured.
  ///
  /// In zh, this message translates to:
  /// **'已配置 Personal Access Token'**
  String get settingsTokenConfigured;

  /// No description provided for @settingsTokenMissing.
  ///
  /// In zh, this message translates to:
  /// **'未配置 Personal Access Token'**
  String get settingsTokenMissing;

  /// No description provided for @settingsTokenLink.
  ///
  /// In zh, this message translates to:
  /// **'创建 Token'**
  String get settingsTokenLink;

  /// No description provided for @settingsTokenClear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get settingsTokenClear;

  /// No description provided for @settingsTokenSaved.
  ///
  /// In zh, this message translates to:
  /// **'Token 已保存'**
  String get settingsTokenSaved;

  /// No description provided for @settingsTokenCleared.
  ///
  /// In zh, this message translates to:
  /// **'Token 已清除'**
  String get settingsTokenCleared;

  /// No description provided for @settingsSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get settingsSave;

  /// No description provided for @settingsAbout.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In zh, this message translates to:
  /// **'应用版本'**
  String get settingsVersion;

  /// No description provided for @settingsAntdVersion.
  ///
  /// In zh, this message translates to:
  /// **'antd_flutter_plus 版本'**
  String get settingsAntdVersion;

  /// No description provided for @settingsComponentCount.
  ///
  /// In zh, this message translates to:
  /// **'组件数量'**
  String get settingsComponentCount;

  /// No description provided for @settingsRepo.
  ///
  /// In zh, this message translates to:
  /// **'开源地址'**
  String get settingsRepo;

  /// No description provided for @settingsPrivacy.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get settingsPrivacy;

  /// No description provided for @settingsView.
  ///
  /// In zh, this message translates to:
  /// **'查看'**
  String get settingsView;

  /// No description provided for @settingsCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get settingsCancel;

  /// No description provided for @upgradeCheck.
  ///
  /// In zh, this message translates to:
  /// **'检查更新'**
  String get upgradeCheck;

  /// No description provided for @upgradeLatest.
  ///
  /// In zh, this message translates to:
  /// **'已是最新版本'**
  String get upgradeLatest;

  ///
  ///
  /// In zh, this message translates to:
  /// **'发现新版本 {version}'**
  String upgradeNewVersion(String version);

  /// No description provided for @upgradeNoNotes.
  ///
  /// In zh, this message translates to:
  /// **'该版本未提供更新说明。'**
  String get upgradeNoNotes;

  /// No description provided for @upgradeGoRelease.
  ///
  /// In zh, this message translates to:
  /// **'前往 GitHub 下载'**
  String get upgradeGoRelease;

  /// No description provided for @upgradeDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载更新'**
  String get upgradeDownload;

  ///
  ///
  /// In zh, this message translates to:
  /// **'下载中 {percent}% · {received} / {total} MB'**
  String upgradeDownloading(int percent, String received, String total);

  /// No description provided for @upgradeInstall.
  ///
  /// In zh, this message translates to:
  /// **'安装更新'**
  String get upgradeInstall;

  /// No description provided for @deferredLoading.
  ///
  /// In zh, this message translates to:
  /// **'页面加载中…'**
  String get deferredLoading;

  /// No description provided for @deferredFailed.
  ///
  /// In zh, this message translates to:
  /// **'页面加载失败'**
  String get deferredFailed;

  /// No description provided for @deferredFailedHint.
  ///
  /// In zh, this message translates to:
  /// **'请检查网络后重试，或刷新页面。'**
  String get deferredFailedHint;

  /// No description provided for @deferredRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get deferredRetry;

  /// No description provided for @demoWhenToUse.
  ///
  /// In zh, this message translates to:
  /// **'何时使用'**
  String get demoWhenToUse;

  /// No description provided for @deferredReload.
  ///
  /// In zh, this message translates to:
  /// **'刷新页面'**
  String get deferredReload;

  /// No description provided for @demoCodeDemos.
  ///
  /// In zh, this message translates to:
  /// **'代码演示'**
  String get demoCodeDemos;

  /// No description provided for @devicePreviewExit.
  ///
  /// In zh, this message translates to:
  /// **'退出预览'**
  String get devicePreviewExit;

  /// No description provided for @devicePreviewEnter.
  ///
  /// In zh, this message translates to:
  /// **'移动端预览'**
  String get devicePreviewEnter;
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
