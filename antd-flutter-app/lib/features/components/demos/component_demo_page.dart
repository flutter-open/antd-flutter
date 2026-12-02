import 'dart:async';

import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/github_constants.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/router/app_navigator.dart';
import '../../../shared/widgets/api_table.dart';
import '../../../shared/widgets/code_block.dart';
import '../../../split/components_split_view.dart';
import '../overview/component_list_pane.dart';
import 'demo_registry.dart';

/// 组件 Demo 页：宽屏左列表 + 右详情，窄屏仅详情。
class ComponentDemoPage extends StatefulWidget {
  const ComponentDemoPage({super.key, required this.id, this.demo});

  final String id;
  final String? demo;

  @override
  State<ComponentDemoPage> createState() => _ComponentDemoPageState();
}

class _ComponentDemoPageState extends State<ComponentDemoPage> {
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{};
  final GlobalKey _introKey = GlobalKey();
  final GlobalKey _apiKey = GlobalKey();
  Timer? _highlightTimer;
  String? _highlighted;

  @override
  void initState() {
    super.initState();
    _scheduleScrollToDemo();
  }

  @override
  void didUpdateWidget(covariant ComponentDemoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.demo != widget.demo || oldWidget.id != widget.id) {
      _scheduleScrollToDemo();
    }
  }

  @override
  void dispose() {
    _highlightTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _scheduleScrollToDemo() {
    final String? demo = widget.demo;
    if (demo == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final BuildContext? target = _sectionKeys[demo]?.currentContext;
      if (target == null) {
        debugPrint('[ComponentDemoPage] 未找到 demo：${widget.id}/$demo');
        return;
      }
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        alignment: 0.08,
      );
      setState(() => _highlighted = demo);
      _highlightTimer?.cancel();
      _highlightTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _highlighted = null);
        }
      });
    });
  }

  GlobalKey _keyFor(String name) =>
      _sectionKeys.putIfAbsent(name, () => GlobalKey());

  void _scrollTo(GlobalKey key) {
    final BuildContext? target = key.currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AntdComponentDemo? component = antdComponentDemos
        .where((AntdComponentDemo item) => item.id == widget.id)
        .firstOrNull;
    return ComponentsSplitView(
      list: ComponentListPane(selectedId: widget.id),
      detail: _buildDetail(context, component),
    );
  }

  Widget _buildDetail(BuildContext context, AntdComponentDemo? component) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final bool wide = AntBreakpoints.isUp(context, AntBreakpoint.xl);

    if (component == null) {
      return Center(child: AntEmpty(description: l10n.demoNotFound));
    }

    final List<Widget> demoCards = <Widget>[
      for (final AntdDemoShowcase showcase in component.showcases)
        Padding(
          key: _keyFor(showcase.name),
          padding: EdgeInsets.only(bottom: theme.s(16)),
          child: _DemoSection(
            componentId: component.id,
            showcase: showcase,
            highlighted: _highlighted == showcase.name,
          ),
        ),
    ];

    final Widget content = Scrollbar(
      controller: _scrollController,
      child: ListView(
        controller: _scrollController,
        padding: EdgeInsets.all(theme.s(wide ? 32 : 16)),
        children: <Widget>[
          if (!wide)
            Padding(
              padding: EdgeInsets.only(bottom: theme.s(8)),
              child: Align(
                alignment: Alignment.centerLeft,
                child: AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  icon: const AntdIcon(AntIcons.arrowLeftOutlined),
                  onTap: () => AntdNavigator.goComponents(context),
                  child: Text(l10n.demoBackToList),
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                component.title,
                style: TextStyle(
                  fontSize: theme.font.fontSizeHeading1,
                  fontWeight: FontWeight.w600,
                  color: theme.colorText,
                  height: 1.2,
                ),
              ),
              if (component.subtitle.isNotEmpty) ...<Widget>[
                SizedBox(width: theme.s(3)),
                Padding(
                  padding: EdgeInsets.only(bottom: theme.s(1)),
                  child: Text(
                    component.subtitle,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeHeading3,
                      color: theme.colorTextSecondary,
                    ),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: theme.s(8)),
          Text(
            component.description,
            style: TextStyle(
              fontSize: theme.font.fontSizeLG,
              height: 1.6,
              color: theme.colorTextSecondary,
            ),
          ),
          if (component.whenToUse.isNotEmpty)
            Column(
              key: _introKey,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: theme.s(8)),
                Text(
                  l10n.demoWhenToUse,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeHeading3,
                    fontWeight: FontWeight.w600,
                    color: theme.colorText,
                  ),
                ),
                SizedBox(height: theme.s(4)),
                for (final String item in component.whenToUse)
                  Padding(
                    padding: EdgeInsets.only(bottom: theme.s(2)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.only(
                            top: theme.s(1),
                            right: theme.s(2),
                          ),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: theme.colorTextTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item,
                            style: TextStyle(
                              fontSize: theme.font.fontSize,
                              height: 1.7,
                              color: theme.colorTextSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          if (component.showcases.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: theme.s(48)),
              child: AntEmpty(description: l10n.demoEmpty),
            ),
          SizedBox(height: theme.s(16)),
          if (demoCards.isNotEmpty)
            wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            for (int i = 0; i < demoCards.length; i += 2)
                              demoCards[i],
                          ],
                        ),
                      ),
                      SizedBox(width: theme.s(4)),
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            for (int i = 1; i < demoCards.length; i += 2)
                              demoCards[i],
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(children: demoCards),
          if (component.apiDocs.isNotEmpty) ...<Widget>[
            SizedBox(height: theme.s(40)),
            Text(
              key: _apiKey,
              l10n.demoApiTitle,
              style: TextStyle(
                fontSize: theme.font.fontSizeHeading3,
                fontWeight: FontWeight.w600,
                color: theme.colorText,
              ),
            ),
            SizedBox(height: theme.s(16)),
            AntdApiTable(entries: component.apiDocs),
          ],
          SizedBox(height: theme.s(48)),
        ],
      ),
    );

    if (!wide) {
      return content;
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(child: content),
        SizedBox(
          width: 180,
          child: Padding(
            padding: EdgeInsets.only(right: theme.s(6), top: theme.s(32)),
            child: _DemoToc(
              component: component,
              onSelect: (String id) {
                if (id == '__intro') {
                  _scrollTo(_introKey);
                } else if (id == '__api') {
                  _scrollTo(_apiKey);
                } else {
                  _scrollTo(_keyFor(id));
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _DemoSection extends StatefulWidget {
  const _DemoSection({
    required this.componentId,
    required this.showcase,
    required this.highlighted,
  });

  final String componentId;
  final AntdDemoShowcase showcase;
  final bool highlighted;

  @override
  State<_DemoSection> createState() => _DemoSectionState();
}

class _DemoSectionState extends State<_DemoSection> {
  bool _showSource = false;
  bool _hovering = false;

  void _copyLink() {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final String url =
        '${AntdGithubConstants.pagesBaseUrl}/components/'
        '${widget.componentId}/${widget.showcase.name}';
    Clipboard.setData(ClipboardData(text: url));
    if (kIsWeb) {
      AntdNavigator.replaceComponentDemo(
        context,
        widget.componentId,
        widget.showcase.name,
      );
    }
    AntMessage.show(
      context,
      Text(l10n.demoLinkCopied),
      type: AntMessageType.success,
    );
  }

  void _openFullscreen() {
    Navigator.of(context, rootNavigator: true).push<void>(
      PageRouteBuilder<void>(
        opaque: true,
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return _FullscreenDemo(showcase: widget.showcase);
            },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: theme.motionDurationMid,
        curve: theme.motionEaseOut,
        padding: EdgeInsets.all(theme.s(1)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(theme.borderRadiusLG),
          border: Border.all(
            color: widget.highlighted
                ? theme.colorPrimary
                : _hovering
                ? theme.colorSplit
                : Colors.transparent,
          ),
          boxShadow: _hovering
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: theme.s(6),
                vertical: theme.s(10),
              ),
              decoration: BoxDecoration(
                color: theme.colorBgContainer,
                borderRadius: BorderRadius.circular(theme.borderRadiusLG),
                border: Border.all(color: theme.colorSplit),
              ),
              child: Center(child: widget.showcase.builder(context)),
            ),
            SizedBox(height: theme.s(4)),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    widget.showcase.title,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeLG,
                      fontWeight: FontWeight.w600,
                      color: theme.colorText,
                    ),
                  ),
                ),
                AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  icon: const AntdIcon(AntIcons.linkOutlined),
                  onTap: _copyLink,
                  child: Text(l10n.demoCopyLink),
                ),
              ],
            ),
            SizedBox(height: theme.s(1)),
            Text(
              widget.showcase.description,
              style: TextStyle(
                fontSize: theme.font.fontSizeSM,
                height: 1.6,
                color: theme.colorTextTertiary,
              ),
            ),
            SizedBox(height: theme.s(2)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  icon: const AntdIcon(AntIcons.codeOutlined),
                  onTap: () => setState(() => _showSource = !_showSource),
                  child: Text(
                    _showSource ? l10n.demoHideSource : l10n.demoViewSource,
                  ),
                ),
                SizedBox(width: theme.s(4)),
                AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  icon: const AntdIcon(AntIcons.fullscreenOutlined),
                  onTap: _openFullscreen,
                  child: Text(l10n.demoFullscreen),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              alignment: Alignment.topCenter,
              child: _showSource
                  ? Padding(
                      padding: EdgeInsets.only(top: theme.s(2)),
                      child: AntdCodeBlock(
                        assetPath: widget.showcase.assetPath,
                        title:
                            '${widget.componentId}/${widget.showcase.name}.dart',
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DemoToc extends StatelessWidget {
  const _DemoToc({required this.component, required this.onSelect});

  final AntdComponentDemo component;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final TextStyle itemStyle = TextStyle(
      fontSize: theme.font.fontSizeSM,
      color: theme.colorTextSecondary,
    );
    final TextStyle groupStyle = TextStyle(
      fontSize: theme.font.fontSizeSM,
      color: theme.colorTextTertiary,
      fontWeight: FontWeight.w500,
    );
    Widget item(String id, String label) => Padding(
      padding: EdgeInsets.only(left: theme.s(2), top: theme.s(1)),
      child: InkWell(
        onTap: () => onSelect(id),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: theme.s(1)),
          child: Text(label, style: itemStyle),
        ),
      ),
    );
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          item('__intro', l10n.demoWhenToUse),
          SizedBox(height: theme.s(2)),
          Text(l10n.demoCodeDemos, style: groupStyle),
          SizedBox(height: theme.s(1)),
          for (final AntdDemoShowcase showcase in component.showcases)
            item(showcase.name, showcase.title),
          SizedBox(height: theme.s(2)),
          item('__api', l10n.demoApiTitle),
        ],
      ),
    );
  }
}

class _FullscreenDemo extends StatelessWidget {
  const _FullscreenDemo({required this.showcase});

  final AntdDemoShowcase showcase;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: Scaffold(
        backgroundColor: theme.colorBgContainer,
        body: SafeArea(
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(48),
                  child: Center(
                    child: SingleChildScrollView(
                      child: showcase.builder(context),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: AntButton(
                  type: AntButtonType.primary,
                  icon: const AntdIcon(AntIcons.closeOutlined),
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Text(l10n.demoClose),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
