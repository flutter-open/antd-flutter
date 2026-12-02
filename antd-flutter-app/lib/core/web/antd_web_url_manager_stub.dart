/// 非 Web 平台空实现。
class AntdWebUrlManager {
  AntdWebUrlManager._();

  static void usePathUrlStrategy() {}

  static void hardReload() {}

  static String? consumeRedirectPath() => null;
}
