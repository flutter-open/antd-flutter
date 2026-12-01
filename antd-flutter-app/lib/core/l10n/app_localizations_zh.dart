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
}
