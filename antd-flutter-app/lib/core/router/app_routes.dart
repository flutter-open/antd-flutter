/// 路由路径与参数常量；业务代码严禁硬编码字符串路径。
abstract final class AntdRoutes {
  static const String home = '/';
  static const String components = '/components';
  static const String theme = '/theme';
  static const String design = '/design';
  static const String issue = '/issue';
  static const String settings = '/settings';

  static const String componentIdSegment = ':id';
  static const String componentDemoSegment = ':demo';

  static const String paramComponentId = 'id';
  static const String paramDemoName = 'demo';

  static const String deepLinkScheme = 'antdflutterapp';

  static String componentDetail(String id) => '$components/$id';

  static String componentDemo(String id, String demo) =>
      '$components/$id/$demo';
}
