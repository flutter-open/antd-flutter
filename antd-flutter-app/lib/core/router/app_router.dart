import 'package:go_router/go_router.dart';

import '../../features/components/demos/component_demo_page.dart';
import '../../features/components/overview/components_overview_page.dart';
import '../../features/design/design_page.dart';
import '../../features/home/home_page.dart';
import '../../features/issue/issue_page.dart';
import '../../features/settings/settings_page.dart';
import '../../features/theme_editor/theme_editor_page.dart';
import 'app_routes.dart';
import 'app_shell.dart';

/// 由 main.dart 调用，initialLocation 支持 Web 404 重定向恢复。
GoRouter createAppRouter({String initialLocation = AntdRoutes.home}) => GoRouter(
      initialLocation: initialLocation,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(path: AntdRoutes.home, builder: (_, _) => const HomePage()),
            GoRoute(
              path: AntdRoutes.components,
              builder: (_, _) => const ComponentsOverviewPage(),
              routes: [
                GoRoute(
                  path: AntdRoutes.componentIdSegment,
                  builder: (_, s) => ComponentDemoPage(
                    id: s.pathParameters[AntdRoutes.paramComponentId]!,
                  ),
                  routes: [
                    GoRoute(
                      path: AntdRoutes.componentDemoSegment,
                      builder: (_, s) => ComponentDemoPage(
                        id: s.pathParameters[AntdRoutes.paramComponentId]!,
                        demo: s.pathParameters[AntdRoutes.paramDemoName],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            GoRoute(path: AntdRoutes.theme, builder: (_, _) => const ThemeEditorPage()),
            GoRoute(path: AntdRoutes.design, builder: (_, _) => const DesignPage()),
            GoRoute(path: AntdRoutes.issue, builder: (_, _) => const IssuePage()),
            GoRoute(path: AntdRoutes.settings, builder: (_, _) => const SettingsPage()),
          ],
        ),
      ],
    );
