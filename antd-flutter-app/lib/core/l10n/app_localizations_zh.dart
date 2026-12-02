// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'AntdFlutterApp';

  @override
  String get navHome => '首页';

  @override
  String get navComponents => '组件';

  @override
  String get navTheme => '主题';

  @override
  String get navDesign => '设计';

  @override
  String get navIssue => '问题反馈';

  @override
  String get navSettings => '设置';

  @override
  String get privacyTitle => '隐私政策';

  @override
  String get privacySummary =>
      '本应用仅在本地存储您的偏好设置（语言/主题/窗口尺寸）；GitHub 个人令牌仅存储于设备安全存储，不上传任何服务器；网络请求仅用于您主动操作的 GitHub Issue 提交/查询；不包含任何统计埋点、广告 SDK、第三方数据收集。';

  @override
  String get privacyAgree => '同意并继续';

  @override
  String get privacyDisagree => '不同意';

  @override
  String get privacyDisagreeConfirm => '不同意将无法使用本应用，确定退出吗？';

  @override
  String get privacyViewFull => '查看完整政策';

  @override
  String get homeHeroTag => 'Ant Design for Flutter';

  @override
  String get homeHeroTitle => '构建优雅的跨端界面';

  @override
  String get homeHeroSubtitle =>
      'antd_flutter_plus 组件库的展示与文档应用，支持主题定制、多语言、折叠屏与 Web 分包。';

  @override
  String get homeStart => '开始使用';

  @override
  String get homeThemeConfig => '主题配置';

  @override
  String get homeFeaturesTitle => '核心特性';

  @override
  String get homeFeatureThemeTitle => '主题系统';

  @override
  String get homeFeatureThemeDesc => '基于 Seed Token 派生完整设计变量，支持明暗主题与实时预览。';

  @override
  String get homeFeatureComponentsTitle => '组件丰富';

  @override
  String get homeFeatureComponentsDesc =>
      '覆盖基础、布局、数据展示与反馈等场景的 Ant Design 风格组件。';

  @override
  String get homeFeatureI18nTitle => '多语言';

  @override
  String get homeFeatureI18nDesc => '内置简体中文、繁体中文与英文，文案统一走 ARB 资源。';

  @override
  String get homeFeatureFoldTitle => '折叠屏适配';

  @override
  String get homeFeatureFoldDesc => '根据断点与折叠状态自动切换单双栏，兼容鸿蒙与桌面窗口。';

  @override
  String get homeFeatureWebTitle => 'Web 分包';

  @override
  String get homeFeatureWebDesc => '按页面延迟加载，降低首屏体积，提升 Web 端加载体验。';

  @override
  String get homeFeatureSourceTitle => '源码同步';

  @override
  String get homeFeatureSourceDesc => 'Demo 源码自动复制为资产并生成注册表，文档与示例始终一致。';

  @override
  String get homeQuickTitle => '快速入口';

  @override
  String get homeQuickComponents => '浏览组件';

  @override
  String get homeQuickComponentsDesc => '查看全部组件与交互示例';

  @override
  String get homeQuickDesign => '设计指南';

  @override
  String get homeQuickDesignDesc => '颜色、字体、间距与阴影规范';

  @override
  String get homeQuickIssue => '问题反馈';

  @override
  String get homeQuickIssueDesc => '提交缺陷或组件需求';

  @override
  String get componentsSearchHint => '搜索组件';

  @override
  String componentsTotal(int count) {
    return '共 $count 个组件';
  }

  @override
  String get componentsSelectHint => '从左侧选择一个组件查看详情';

  @override
  String get componentsEmpty => '没有匹配的组件';

  @override
  String get demoViewSource => '查看源码';

  @override
  String get demoHideSource => '收起源码';

  @override
  String get demoFullscreen => '全屏';

  @override
  String get demoCopyLink => '复制链接';

  @override
  String get demoLinkCopied => '链接已复制';

  @override
  String get demoApiTitle => 'API';

  @override
  String get demoNotFound => '组件不存在';

  @override
  String get demoEmpty => '该组件还没有 Demo';

  @override
  String get demoBackToList => '返回组件列表';

  @override
  String get demoClose => '关闭';

  @override
  String get themeEditorTitle => '主题编辑器';

  @override
  String get themeEditorSubtitle => '编辑 Seed Token，实时作用于全局主题与预览区。';

  @override
  String get themeEditorGlobal => '全局';

  @override
  String get themeEditorTabColor => '色彩';

  @override
  String get themeEditorTabSize => '尺寸';

  @override
  String get themeEditorTabStyle => '风格';

  @override
  String get themeEditorColorPrimary => '品牌色';

  @override
  String get themeEditorColorSuccess => '成功色';

  @override
  String get themeEditorColorWarning => '警告色';

  @override
  String get themeEditorColorError => '错误色';

  @override
  String get themeEditorColorInfo => '信息色';

  @override
  String get themeEditorColorLink => '链接色';

  @override
  String get themeEditorColorTextBase => '文本基色';

  @override
  String get themeEditorColorBgBase => '背景基色';

  @override
  String get themeEditorFontSize => '基础字号';

  @override
  String get themeEditorBorderRadius => '基础圆角';

  @override
  String get themeEditorControlHeight => '控件高度';

  @override
  String get themeEditorSizeUnit => '尺寸单元';

  @override
  String get themeEditorLineWidth => '线宽';

  @override
  String get themeEditorWireframe => '线框风格';

  @override
  String get themeEditorFontFamily => '字体族';

  @override
  String get themeEditorReset => '重置';

  @override
  String get themeEditorExport => '导出配置';

  @override
  String get themeEditorExportTitle => '导出主题配置';

  @override
  String get themeEditorExportHint =>
      '以下 JSON 与 AntSeedToken 字段一致，可直接用于 ConfigProvider。';

  @override
  String get themeEditorCopyJson => '复制 JSON';

  @override
  String get themeEditorCopied => '已复制到剪贴板';

  @override
  String get themeEditorPreview => '预览';

  @override
  String get themeEditorLight => '亮色';

  @override
  String get themeEditorDark => '暗色';

  @override
  String get themeEditorPreviewCard => '组件预览';

  @override
  String get themeEditorPreviewParagraph => '这是一段用于预览字号、行高与文本颜色的示例文字。';

  @override
  String get themeEditorPreviewForm => '表单与反馈';

  @override
  String get themeEditorPreviewInput => '请输入内容';

  @override
  String get themeEditorPreviewSwitch => '开关';

  @override
  String get themeEditorPreviewAlert => '操作成功，主题已即时生效。';

  @override
  String get themeEditorColorShadow => '阴影色';

  @override
  String get themeEditorFocusOutline => '聚焦描边';

  @override
  String get designTitle => '设计指南';

  @override
  String get designNavPrinciples => '设计原则';

  @override
  String get designNavColor => '色彩';

  @override
  String get designNavTypography => '字体';

  @override
  String get designNavSpacing => '间距';

  @override
  String get designNavShadow => '阴影';

  @override
  String get designPrincipleNaturalTitle => '自然';

  @override
  String get designPrincipleNaturalDesc => '遵循用户直觉与真实世界的映射，让界面自然、可预期。';

  @override
  String get designPrincipleCertaintyTitle => '确定性';

  @override
  String get designPrincipleCertaintyDesc => '每个元素都有明确的目标与反馈，减少用户的猜测成本。';

  @override
  String get designPrincipleMeaningfulTitle => '意义感';

  @override
  String get designPrincipleMeaningfulDesc => '设计服务于业务目标，让用户感知到每一步操作的价值。';

  @override
  String get designPrincipleGrowthTitle => '成长性';

  @override
  String get designPrincipleGrowthDesc => '为扩展而设计，组件与规范随业务持续演进。';

  @override
  String get designColorBrand => '品牌色';

  @override
  String get designColorNeutral => '中性色';

  @override
  String get designColorCopied => '色值已复制';

  @override
  String get designBody => '正文';

  @override
  String get designSecondary => '辅助文字';

  @override
  String get designShadowCard => '卡片阴影';

  @override
  String get designShadowPrimary => '一级阴影';

  @override
  String get designShadowSecondary => '二级阴影';

  @override
  String get issueTitle => '问题反馈';

  @override
  String get issueSubtitle => '在 GitHub 上反馈组件问题与建议，提交后由维护者跟进。';

  @override
  String get issueCreate => '提交 Issue';

  @override
  String get issueFilterAll => '全部组件';

  @override
  String get issueCountsLoading => '统计中…';

  @override
  String get issueCountsFailed => '统计失败';

  @override
  String issueCounts(int open, int closed) {
    return '共 $open 个待处理 · $closed 个已关闭';
  }

  @override
  String get issueRefresh => '刷新';

  @override
  String get issueOpen => '待处理';

  @override
  String get issueClosed => '已关闭';

  @override
  String issueMeta(String user, String date, int comments) {
    return '$user · $date · $comments 条评论';
  }

  @override
  String get issueEmpty => '暂无 Issue';

  @override
  String get issueLoadFailed => 'Issue 加载失败';

  @override
  String get issueRetry => '重试';

  @override
  String get issueErrorUnauthorized => '认证失败，请检查 GitHub Token 是否有效。';

  @override
  String get issueErrorRateLimited => '请求过于频繁，请稍后再试。';

  @override
  String get issueErrorNetwork => '网络异常，请检查连接后重试。';

  @override
  String get issueTokenTitle => '设置 GitHub Token';

  @override
  String get issueTokenHint => 'Personal Access Token 仅保存在本机安全存储，用于创建 Issue。';

  @override
  String get issueTokenPlaceholder => 'ghp_xxx';

  @override
  String get issueTokenScopeHint => '需要 public_repo 权限（公开仓库可提交 Issue）。';

  @override
  String get issueTokenSave => '保存';

  @override
  String get issueTokenRequired => '创建 Issue 需要先设置 Token。';

  @override
  String issueDetailMeta(String user, String date, int comments) {
    return '$user 创建于 $date · $comments 条评论';
  }

  @override
  String get issueOpenInGithub => '在 GitHub 打开';

  @override
  String get issueBodyTitle => '问题描述';

  @override
  String get issueBodyEmpty => '未提供描述';

  @override
  String issueCommentsTitle(int count) {
    return '评论（$count）';
  }

  @override
  String get issueCommentsEmpty => '暂无评论';

  @override
  String issueTitlePreview(String component, String summary) {
    return '[$component] $summary';
  }

  @override
  String get issueTitlePreviewEmpty => '请选择组件并填写标题';

  @override
  String get issueFormComponent => '所属组件';

  @override
  String get issueFormTitle => '问题标题';

  @override
  String get issueFormTitleHint => '简要描述问题';

  @override
  String get issueFormBody => '问题详情';

  @override
  String get issueFormBodyHint => '复现步骤、期望结果、实际结果。';

  @override
  String get issueFormLabelHint => '将自动附加 comp:<组件> 与 type:bug 标签。';

  @override
  String get issueFormRequired => '请填写完整信息。';

  @override
  String get issueCancel => '取消';

  @override
  String get issueSubmit => '提交';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsSubtitle => '调整外观、语言、窗口与 GitHub 连接。';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsThemeMode => '主题模式';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get settingsLanguage => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhTw => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get settingsDesktop => '桌面';

  @override
  String get settingsWindowSize => '窗口尺寸';

  @override
  String get settingsPresetCompact => '紧凑';

  @override
  String get settingsPresetDefault => '默认';

  @override
  String get settingsPresetWide => '宽屏';

  @override
  String get settingsPresetFit => '适应屏幕';

  @override
  String get settingsRememberWindow => '记住窗口大小';

  @override
  String get settingsCurrentSize => '当前尺寸';

  @override
  String get settingsRefreshSize => '刷新尺寸';

  @override
  String get settingsGithub => 'GitHub';

  @override
  String get settingsTokenConfigured => '已配置 Personal Access Token';

  @override
  String get settingsTokenMissing => '未配置 Personal Access Token';

  @override
  String get settingsTokenLink => '创建 Token';

  @override
  String get settingsTokenClear => '清除';

  @override
  String get settingsTokenSaved => 'Token 已保存';

  @override
  String get settingsTokenCleared => 'Token 已清除';

  @override
  String get settingsSave => '保存';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsVersion => '应用版本';

  @override
  String get settingsAntdVersion => 'antd_flutter_plus 版本';

  @override
  String get settingsComponentCount => '组件数量';

  @override
  String get settingsRepo => '开源地址';

  @override
  String get settingsPrivacy => '隐私政策';

  @override
  String get settingsView => '查看';

  @override
  String get settingsCancel => '取消';

  @override
  String get upgradeCheck => '检查更新';

  @override
  String get upgradeLatest => '已是最新版本';

  @override
  String upgradeNewVersion(String version) {
    return '发现新版本 $version';
  }

  @override
  String get upgradeNoNotes => '该版本未提供更新说明。';

  @override
  String get upgradeGoRelease => '前往 GitHub 下载';

  @override
  String get upgradeDownload => '下载更新';

  @override
  String upgradeDownloading(int percent, String received, String total) {
    return '下载中 $percent% · $received / $total MB';
  }

  @override
  String get upgradeInstall => '安装更新';

  @override
  String get deferredLoading => '页面加载中…';

  @override
  String get deferredFailed => '页面加载失败';

  @override
  String get deferredFailedHint => '请检查网络后重试，或刷新页面。';

  @override
  String get deferredRetry => '重试';

  @override
  String get demoWhenToUse => '何时使用';

  @override
  String get deferredReload => '刷新页面';

  @override
  String get demoCodeDemos => '代码演示';

  @override
  String get devicePreviewExit => '退出预览';

  @override
  String get devicePreviewEnter => '移动端预览';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appTitle => 'AntdFlutterApp';

  @override
  String get navHome => '首頁';

  @override
  String get navComponents => '組件';

  @override
  String get navTheme => '主題';

  @override
  String get navDesign => '設計';

  @override
  String get navIssue => '問題反饋';

  @override
  String get navSettings => '設置';

  @override
  String get privacyTitle => '隱私政策';

  @override
  String get privacySummary =>
      '本應用僅在本地儲存您的偏好設定（語言/主題/視窗尺寸）；GitHub 個人權杖僅儲存於裝置安全儲存，不上傳任何伺服器；網路請求僅用於您主動操作的 GitHub Issue 提交/查詢；不包含任何統計埋點、廣告 SDK、第三方資料收集。';

  @override
  String get privacyAgree => '同意並繼續';

  @override
  String get privacyDisagree => '不同意';

  @override
  String get privacyDisagreeConfirm => '不同意將無法使用本應用，確定退出嗎？';

  @override
  String get privacyViewFull => '查看完整政策';

  @override
  String get homeHeroTag => 'Ant Design for Flutter';

  @override
  String get homeHeroTitle => '建構優雅的跨端介面';

  @override
  String get homeHeroSubtitle =>
      'antd_flutter_plus 元件庫的展示與文件應用，支援主題客製、多語言、摺疊螢幕與 Web 分包。';

  @override
  String get homeStart => '開始使用';

  @override
  String get homeThemeConfig => '主題設定';

  @override
  String get homeFeaturesTitle => '核心特性';

  @override
  String get homeFeatureThemeTitle => '主題系統';

  @override
  String get homeFeatureThemeDesc => '基於 Seed Token 派生完整設計變數，支援明暗主題與即時預覽。';

  @override
  String get homeFeatureComponentsTitle => '元件豐富';

  @override
  String get homeFeatureComponentsDesc =>
      '涵蓋基礎、版面、資料展示與回饋等場景的 Ant Design 風格元件。';

  @override
  String get homeFeatureI18nTitle => '多語言';

  @override
  String get homeFeatureI18nDesc => '內建簡體中文、繁體中文與英文，文案統一走 ARB 資源。';

  @override
  String get homeFeatureFoldTitle => '摺疊螢幕適配';

  @override
  String get homeFeatureFoldDesc => '依斷點與摺疊狀態自動切換單雙欄，相容鴻蒙與桌面視窗。';

  @override
  String get homeFeatureWebTitle => 'Web 分包';

  @override
  String get homeFeatureWebDesc => '依頁面延遲載入，降低首屏體積，提升 Web 端載入體驗。';

  @override
  String get homeFeatureSourceTitle => '原始碼同步';

  @override
  String get homeFeatureSourceDesc => 'Demo 原始碼自動複製為資產並產生註冊表，文件與範例始終一致。';

  @override
  String get homeQuickTitle => '快速入口';

  @override
  String get homeQuickComponents => '瀏覽元件';

  @override
  String get homeQuickComponentsDesc => '查看全部元件與互動範例';

  @override
  String get homeQuickDesign => '設計指南';

  @override
  String get homeQuickDesignDesc => '顏色、字體、間距與陰影規範';

  @override
  String get homeQuickIssue => '問題回饋';

  @override
  String get homeQuickIssueDesc => '提交缺陷或元件需求';

  @override
  String get componentsSearchHint => '搜尋元件';

  @override
  String componentsTotal(int count) {
    return '共 $count 個元件';
  }

  @override
  String get componentsSelectHint => '從左側選擇一個元件查看詳情';

  @override
  String get componentsEmpty => '沒有符合的元件';

  @override
  String get demoViewSource => '查看原始碼';

  @override
  String get demoHideSource => '收合原始碼';

  @override
  String get demoFullscreen => '全螢幕';

  @override
  String get demoCopyLink => '複製連結';

  @override
  String get demoLinkCopied => '連結已複製';

  @override
  String get demoApiTitle => 'API';

  @override
  String get demoNotFound => '元件不存在';

  @override
  String get demoEmpty => '該元件尚無 Demo';

  @override
  String get demoBackToList => '返回元件列表';

  @override
  String get demoClose => '關閉';

  @override
  String get themeEditorTitle => '主題編輯器';

  @override
  String get themeEditorSubtitle => '編輯 Seed Token，即時作用於全域主題與預覽區。';

  @override
  String get themeEditorGlobal => '全域';

  @override
  String get themeEditorTabColor => '色彩';

  @override
  String get themeEditorTabSize => '尺寸';

  @override
  String get themeEditorTabStyle => '風格';

  @override
  String get themeEditorColorPrimary => '品牌色';

  @override
  String get themeEditorColorSuccess => '成功色';

  @override
  String get themeEditorColorWarning => '警告色';

  @override
  String get themeEditorColorError => '錯誤色';

  @override
  String get themeEditorColorInfo => '資訊色';

  @override
  String get themeEditorColorLink => '連結色';

  @override
  String get themeEditorColorTextBase => '文字基色';

  @override
  String get themeEditorColorBgBase => '背景基色';

  @override
  String get themeEditorFontSize => '基礎字號';

  @override
  String get themeEditorBorderRadius => '基礎圓角';

  @override
  String get themeEditorControlHeight => '控件高度';

  @override
  String get themeEditorSizeUnit => '尺寸單元';

  @override
  String get themeEditorLineWidth => '線寬';

  @override
  String get themeEditorWireframe => '線框風格';

  @override
  String get themeEditorFontFamily => '字體族';

  @override
  String get themeEditorReset => '重置';

  @override
  String get themeEditorExport => '匯出配置';

  @override
  String get themeEditorExportTitle => '匯出主題配置';

  @override
  String get themeEditorExportHint =>
      '以下 JSON 與 AntSeedToken 欄位一致，可直接用於 ConfigProvider。';

  @override
  String get themeEditorCopyJson => '複製 JSON';

  @override
  String get themeEditorCopied => '已複製到剪貼簿';

  @override
  String get themeEditorPreview => '預覽';

  @override
  String get themeEditorLight => '亮色';

  @override
  String get themeEditorDark => '暗色';

  @override
  String get themeEditorPreviewCard => '元件預覽';

  @override
  String get themeEditorPreviewParagraph => '這是一段用於預覽字號、行高與文字顏色的範例文字。';

  @override
  String get themeEditorPreviewForm => '表單與回饋';

  @override
  String get themeEditorPreviewInput => '請輸入內容';

  @override
  String get themeEditorPreviewSwitch => '開關';

  @override
  String get themeEditorPreviewAlert => '操作成功，主題已即時生效。';

  @override
  String get themeEditorColorShadow => '陰影色';

  @override
  String get themeEditorFocusOutline => '聚焦描邊';

  @override
  String get designTitle => '設計指南';

  @override
  String get designNavPrinciples => '設計原則';

  @override
  String get designNavColor => '色彩';

  @override
  String get designNavTypography => '字體';

  @override
  String get designNavSpacing => '間距';

  @override
  String get designNavShadow => '陰影';

  @override
  String get designPrincipleNaturalTitle => '自然';

  @override
  String get designPrincipleNaturalDesc => '遵循使用者直覺與真實世界的映射，讓介面自然、可預期。';

  @override
  String get designPrincipleCertaintyTitle => '確定性';

  @override
  String get designPrincipleCertaintyDesc => '每個元素都有明確的目標與回饋，減少使用者的猜測成本。';

  @override
  String get designPrincipleMeaningfulTitle => '意義感';

  @override
  String get designPrincipleMeaningfulDesc => '設計服務於業務目標，讓使用者感知到每一步操作的價值。';

  @override
  String get designPrincipleGrowthTitle => '成長性';

  @override
  String get designPrincipleGrowthDesc => '為擴展而設計，元件與規範隨業務持續演進。';

  @override
  String get designColorBrand => '品牌色';

  @override
  String get designColorNeutral => '中性色';

  @override
  String get designColorCopied => '色值已複製';

  @override
  String get designBody => '正文';

  @override
  String get designSecondary => '輔助文字';

  @override
  String get designShadowCard => '卡片陰影';

  @override
  String get designShadowPrimary => '一級陰影';

  @override
  String get designShadowSecondary => '二級陰影';

  @override
  String get issueTitle => '問題回饋';

  @override
  String get issueSubtitle => '在 GitHub 上回饋元件問題與建議，提交後由維護者跟進。';

  @override
  String get issueCreate => '提交 Issue';

  @override
  String get issueFilterAll => '全部元件';

  @override
  String get issueCountsLoading => '統計中…';

  @override
  String get issueCountsFailed => '統計失敗';

  @override
  String issueCounts(int open, int closed) {
    return '共 $open 個待處理 · $closed 個已關閉';
  }

  @override
  String get issueRefresh => '重新整理';

  @override
  String get issueOpen => '待處理';

  @override
  String get issueClosed => '已關閉';

  @override
  String issueMeta(String user, String date, int comments) {
    return '$user · $date · $comments 則留言';
  }

  @override
  String get issueEmpty => '暫無 Issue';

  @override
  String get issueLoadFailed => 'Issue 載入失敗';

  @override
  String get issueRetry => '重試';

  @override
  String get issueErrorUnauthorized => '驗證失敗，請檢查 GitHub Token 是否有效。';

  @override
  String get issueErrorRateLimited => '請求過於頻繁，請稍後再試。';

  @override
  String get issueErrorNetwork => '網路異常，請檢查連線後重試。';

  @override
  String get issueTokenTitle => '設定 GitHub Token';

  @override
  String get issueTokenHint => 'Personal Access Token 僅儲存在本機安全儲存，用於建立 Issue。';

  @override
  String get issueTokenPlaceholder => 'ghp_xxx';

  @override
  String get issueTokenScopeHint => '需要 public_repo 權限（公開倉庫可提交 Issue）。';

  @override
  String get issueTokenSave => '儲存';

  @override
  String get issueTokenRequired => '建立 Issue 需要先設定 Token。';

  @override
  String issueDetailMeta(String user, String date, int comments) {
    return '$user 建立於 $date · $comments 則留言';
  }

  @override
  String get issueOpenInGithub => '在 GitHub 開啟';

  @override
  String get issueBodyTitle => '問題描述';

  @override
  String get issueBodyEmpty => '未提供描述';

  @override
  String issueCommentsTitle(int count) {
    return '留言（$count）';
  }

  @override
  String get issueCommentsEmpty => '暫無留言';

  @override
  String issueTitlePreview(String component, String summary) {
    return '[$component] $summary';
  }

  @override
  String get issueTitlePreviewEmpty => '請選擇元件並填寫標題';

  @override
  String get issueFormComponent => '所屬元件';

  @override
  String get issueFormTitle => '問題標題';

  @override
  String get issueFormTitleHint => '簡要描述問題';

  @override
  String get issueFormBody => '問題詳情';

  @override
  String get issueFormBodyHint => '重現步驟、預期結果、實際結果。';

  @override
  String get issueFormLabelHint => '將自動附加 comp:<元件> 與 type:bug 標籤。';

  @override
  String get issueFormRequired => '請填寫完整資訊。';

  @override
  String get issueCancel => '取消';

  @override
  String get issueSubmit => '提交';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSubtitle => '調整外觀、語言、視窗與 GitHub 連線。';

  @override
  String get settingsAppearance => '外觀';

  @override
  String get settingsThemeMode => '主題模式';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟隨系統';

  @override
  String get settingsLanguage => '語言';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhTw => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get settingsDesktop => '桌面';

  @override
  String get settingsWindowSize => '視窗尺寸';

  @override
  String get settingsPresetCompact => '緊湊';

  @override
  String get settingsPresetDefault => '預設';

  @override
  String get settingsPresetWide => '寬螢幕';

  @override
  String get settingsPresetFit => '適應螢幕';

  @override
  String get settingsRememberWindow => '記住視窗大小';

  @override
  String get settingsCurrentSize => '目前尺寸';

  @override
  String get settingsRefreshSize => '重新整理尺寸';

  @override
  String get settingsGithub => 'GitHub';

  @override
  String get settingsTokenConfigured => '已設定 Personal Access Token';

  @override
  String get settingsTokenMissing => '尚未設定 Personal Access Token';

  @override
  String get settingsTokenLink => '建立 Token';

  @override
  String get settingsTokenClear => '清除';

  @override
  String get settingsTokenSaved => 'Token 已儲存';

  @override
  String get settingsTokenCleared => 'Token 已清除';

  @override
  String get settingsSave => '儲存';

  @override
  String get settingsAbout => '關於';

  @override
  String get settingsVersion => '應用程式版本';

  @override
  String get settingsAntdVersion => 'antd_flutter_plus 版本';

  @override
  String get settingsComponentCount => '元件數量';

  @override
  String get settingsRepo => '開源位址';

  @override
  String get settingsPrivacy => '隱私政策';

  @override
  String get settingsView => '查看';

  @override
  String get settingsCancel => '取消';

  @override
  String get upgradeCheck => '檢查更新';

  @override
  String get upgradeLatest => '已是最新版本';

  @override
  String upgradeNewVersion(String version) {
    return '發現新版本 $version';
  }

  @override
  String get upgradeNoNotes => '此版本未提供更新說明。';

  @override
  String get upgradeGoRelease => '前往 GitHub 下載';

  @override
  String get upgradeDownload => '下載更新';

  @override
  String upgradeDownloading(int percent, String received, String total) {
    return '下載中 $percent% · $received / $total MB';
  }

  @override
  String get upgradeInstall => '安裝更新';

  @override
  String get deferredLoading => '頁面載入中…';

  @override
  String get deferredFailed => '頁面載入失敗';

  @override
  String get deferredFailedHint => '請檢查網路後重試，或重新整理頁面。';

  @override
  String get deferredRetry => '重試';

  @override
  String get demoWhenToUse => '何時使用';

  @override
  String get deferredReload => '重新載入';

  @override
  String get demoCodeDemos => '程式碼演示';

  @override
  String get devicePreviewExit => '退出預覽';

  @override
  String get devicePreviewEnter => '行動端預覽';
}
