/// GitHub 相关常量（仓库、Pages、Issue）。
abstract final class AntdGithubConstants {
  static const String owner = String.fromEnvironment(
    'GITHUB_OWNER',
    defaultValue: 'flutter-open',
  );
  static const String repo = String.fromEnvironment(
    'GITHUB_REPO',
    defaultValue: 'antd-flutter',
  );

  /// 仓库主页。
  static const String baseUrl = 'https://github.com/$owner/$repo';

  /// Pages 站点（App 部署在 /app/ 子路径）。
  static const String pagesBaseUrl =
      'https://flutter-open.github.io/antd-flutter/app';

  /// 隐私政策页。
  static const String privacyPolicyUrl = '$pagesBaseUrl/privacy.html';

  /// GitHub REST API 根地址。
  static const String apiBaseUrl = 'https://api.github.com';

  /// CI 注入 Token：仅内部测试包可用，公开包禁止注入。
  static const String ciToken = String.fromEnvironment(
    'GITHUB_TOKEN',
    defaultValue: '',
  );

  static String get issuesApi => '/repos/$owner/$repo/issues';

  static String issueApi(int number) => '$issuesApi/$number';

  static String issueCommentsApi(int number) => '${issueApi(number)}/comments';

  static String get searchIssuesApi => '/search/issues';

  static String get latestReleaseApi => '/repos/$owner/$repo/releases/latest';

  static String get releasesPageUrl => '$baseUrl/releases/latest';

  static String get newIssueUrl => '$baseUrl/issues/new/choose';

  static String compLabel(String componentId) => 'comp:$componentId';

  static const String typeBug = 'type:bug';
  static const String typeFeature = 'type:feature';
  static const String typeDoc = 'type:doc';

  static const String statusConfirmed = 'status:confirmed';
  static const String statusInProgress = 'status:in-progress';
  static const String statusResolved = 'status:resolved';
  static const String statusWontfix = 'status:wontfix';
}
