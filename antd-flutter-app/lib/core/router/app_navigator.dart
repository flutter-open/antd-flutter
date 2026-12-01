import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_routes.dart';

/// 导航封装：所有跳转入口集中于此，便于维护与埋点。
abstract final class AntdNavigator {
  static void goHome(BuildContext context) => context.go(AntdRoutes.home);
  static void goComponents(BuildContext context) =>
      context.go(AntdRoutes.components);
  static void goComponentDetail(BuildContext context, String id) =>
      context.go(AntdRoutes.componentDetail(id));
  static void goComponentDemo(BuildContext context, String id, String demo) =>
      context.go(AntdRoutes.componentDemo(id, demo));
  static void goTheme(BuildContext context) => context.go(AntdRoutes.theme);
  static void goDesign(BuildContext context) => context.go(AntdRoutes.design);
  static void goIssue(BuildContext context) => context.go(AntdRoutes.issue);
  static void goSettings(BuildContext context) =>
      context.go(AntdRoutes.settings);

  static void replaceComponentDemo(
    BuildContext context,
    String id,
    String demo,
  ) => context.replace(AntdRoutes.componentDemo(id, demo));
}
