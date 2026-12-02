import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'app_routes.dart';

/// 应用导航壳：宽屏左侧 NavigationRail，窄屏底部 NavigationBar。
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const _paths = <String>[
    AntdRoutes.home,
    AntdRoutes.components,
    AntdRoutes.theme,
    AntdRoutes.design,
    AntdRoutes.issue,
    AntdRoutes.settings,
  ];

  int _indexFor(String path) {
    if (path == AntdRoutes.home) return 0;
    for (var i = 1; i < _paths.length; i++) {
      if (path == _paths[i] || path.startsWith('${_paths[i]}/')) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final location = GoRouterState.of(context).uri.path;
    final index = _indexFor(location);
    final labels = [
      l10n.navHome,
      l10n.navComponents,
      l10n.navTheme,
      l10n.navDesign,
      l10n.navIssue,
      l10n.navSettings,
    ];
    final icons = [
      AntIcons.homeOutlined,
      AntIcons.appstoreOutlined,
      AntIcons.bgColorsOutlined,
      AntIcons.highlightOutlined,
      AntIcons.bugOutlined,
      AntIcons.settingOutlined,
    ];

    final isWide = AntBreakpoints.isUp(context, AntBreakpoint.lg);
    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: (i) => context.go(_paths[i]),
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (var i = 0; i < labels.length; i++)
                  NavigationRailDestination(
                    icon: AntdIcon(icons[i]),
                    selectedIcon: AntdIcon(icons[i]),
                    label: Text(labels[i]),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: _PageTransition(location: location, child: child),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: _PageTransition(location: location, child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => context.go(_paths[i]),
        destinations: [
          for (var i = 0; i < labels.length; i++)
            NavigationDestination(icon: AntdIcon(icons[i]), label: labels[i]),
        ],
      ),
    );
  }
}

/// 页面切换动画：淡入 + 轻微上移，时长与曲线取自主题 motion token。
class _PageTransition extends StatelessWidget {
  const _PageTransition({required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    return AnimatedSwitcher(
      duration: theme.motionDurationMid,
      reverseDuration: theme.motionDurationFast,
      switchInCurve: theme.motionEaseOut,
      switchOutCurve: theme.motionEaseInOut,
      transitionBuilder: (Widget child, Animation<double> animation) {
        final Animation<Offset> slide = Tween<Offset>(
          begin: const Offset(0, 0.015),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: KeyedSubtree(key: ValueKey<String>(location), child: child),
    );
  }
}
