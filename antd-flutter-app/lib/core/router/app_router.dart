import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/components/demos/component_demo_page.dart'
    deferred as component_demo_page;
import '../../features/components/overview/components_overview_page.dart'
    deferred as components_page;
import '../../features/design/design_page.dart' deferred as design_page;
import '../../features/home/home_page.dart';
import '../../features/issue/issue_page.dart' deferred as issue_page;
import '../../features/settings/settings_page.dart' deferred as settings_page;
import '../../features/theme_editor/theme_editor_page.dart'
    deferred as theme_editor_page;
import '../../shared/widgets/deferred_page.dart';
import 'app_routes.dart';
import 'app_shell.dart';

Page<void> _deferredPage(
  GoRouterState state,
  Future<void> Function() load,
  Widget Function() builder,
) =>
    NoTransitionPage<void>(
      key: state.pageKey,
      child: DeferredPage(load: load, builder: builder),
    );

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
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _deferredPage(
                    state,
                    components_page.loadLibrary,
                    () => components_page.ComponentsOverviewPage(),
                  ),
              routes: [
                GoRoute(
                  path: AntdRoutes.componentIdSegment,
                  pageBuilder: (BuildContext context, GoRouterState s) =>
                      _deferredPage(
                        s,
                        component_demo_page.loadLibrary,
                        () => component_demo_page.ComponentDemoPage(
                          id: s.pathParameters[AntdRoutes.paramComponentId]!,
                        ),
                      ),
                  routes: [
                    GoRoute(
                      path: AntdRoutes.componentDemoSegment,
                      pageBuilder:
                          (BuildContext context, GoRouterState s) =>
                              _deferredPage(
                                s,
                                component_demo_page.loadLibrary,
                                () => component_demo_page.ComponentDemoPage(
                                  id: s.pathParameters[
                                      AntdRoutes.paramComponentId]!,
                                  demo: s.pathParameters[
                                      AntdRoutes.paramDemoName],
                                ),
                              ),
                    ),
                  ],
                ),
              ],
            ),
            GoRoute(
              path: AntdRoutes.theme,
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _deferredPage(
                    state,
                    theme_editor_page.loadLibrary,
                    () => theme_editor_page.ThemeEditorPage(),
                  ),
            ),
            GoRoute(
              path: AntdRoutes.design,
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _deferredPage(
                    state,
                    design_page.loadLibrary,
                    () => design_page.DesignPage(),
                  ),
            ),
            GoRoute(
              path: AntdRoutes.issue,
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _deferredPage(
                    state,
                    issue_page.loadLibrary,
                    () => issue_page.IssuePage(),
                  ),
            ),
            GoRoute(
              path: AntdRoutes.settings,
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _deferredPage(
                    state,
                    settings_page.loadLibrary,
                    () => settings_page.SettingsPage(),
                  ),
            ),
          ],
        ),
      ],
    );
