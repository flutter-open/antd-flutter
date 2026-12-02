import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../device_preview/device_preview_provider.dart';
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
    final isWeb = kIsWeb;
    final isDesktop =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux);

    // Web 宽屏用顶部导航；原生桌面端宽屏用左侧导航；其余宽度用底部导航。
    if (isWide && isWeb) {
      return Scaffold(
        body: Column(
          children: <Widget>[
            _WebHeader(
              index: index,
              labels: labels,
              icons: icons,
              onSelect: (int i) => context.go(_paths[i]),
            ),
            Expanded(
              child: _PageTransition(location: location, child: child),
            ),
          ],
        ),
      );
    }

    if (isWide && isDesktop) {
      return Scaffold(
        body: Row(
          children: <Widget>[
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: (int i) => context.go(_paths[i]),
              labelType: NavigationRailLabelType.all,
              destinations: <NavigationRailDestination>[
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

/// Web 桌面端顶部导航（仿 ant.design 站点头部）。
class _WebHeader extends ConsumerWidget {
  const _WebHeader({
    required this.index,
    required this.labels,
    required this.icons,
    required this.onSelect,
  });

  final int index;
  final List<String> labels;
  final List<IconData> icons;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: theme.s(6)),
      decoration: BoxDecoration(
        color: theme.colorBgContainer,
        border: Border(bottom: BorderSide(color: theme.colorSplit)),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 210,
            child: Row(
              children: <Widget>[
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: <Color>[theme.colorPrimary, theme.colorInfo],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(theme.borderRadius),
                  ),
                  child: const AntdIcon(
                    AntIcons.thunderboltFilled,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: theme.s(3)),
                Expanded(
                  child: Text(
                    'AntdFlutterApp',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeLG,
                      fontWeight: FontWeight.w600,
                      color: theme.colorText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: theme.s(6)),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  for (var i = 0; i < labels.length; i++)
                    _WebNavItem(
                      label: labels[i],
                      icon: icons[i],
                      selected: i == index,
                      onTap: () => onSelect(i),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(width: theme.s(4)),
          AntButton(
            size: AntButtonSize.small,
            icon: const AntdIcon(AntIcons.mobileOutlined),
            onTap: () =>
                ref.read(antdDevicePreviewEnabledProvider.notifier).toggle(),
            child: Text(l10n.devicePreviewEnter),
          ),
        ],
      ),
    );
  }
}

class _WebNavItem extends StatefulWidget {
  const _WebNavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_WebNavItem> createState() => _WebNavItemState();
}

class _WebNavItemState extends State<_WebNavItem> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    final Color color = widget.selected
        ? theme.colorPrimary
        : _hovering
        ? theme.colorText
        : theme.colorTextSecondary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: theme.motionDurationFast,
          curve: theme.motionEaseOut,
          margin: EdgeInsets.symmetric(horizontal: theme.s(1)),
          padding: EdgeInsets.symmetric(
            horizontal: theme.s(3),
            vertical: theme.s(2),
          ),
          decoration: BoxDecoration(
            color: _hovering ? theme.colorFillQuaternary : Colors.transparent,
            borderRadius: BorderRadius.circular(theme.borderRadius),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  AntdIcon(
                    widget.icon,
                    size: theme.font.fontSize,
                    color: color,
                  ),
                  SizedBox(width: theme.s(2)),
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: theme.font.fontSize,
                      color: color,
                      fontWeight: widget.selected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: -theme.s(2),
                child: AnimatedContainer(
                  duration: theme.motionDurationFast,
                  curve: theme.motionEaseOut,
                  height: 2,
                  decoration: BoxDecoration(
                    color: widget.selected
                        ? theme.colorPrimary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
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
