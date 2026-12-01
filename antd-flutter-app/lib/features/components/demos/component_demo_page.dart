import 'dart:async';
import 'dart:collection';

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

    final LinkedHashMap<String, AntdApiDocEntry> apiEntries =
        LinkedHashMap<String, AntdApiDocEntry>();
    for (final AntdDemoShowcase showcase in component.showcases) {
      for (final AntdApiDocEntry entry in showcase.apiDocs) {
        apiEntries.putIfAbsent(entry.property, () => entry);
      }
    }

    return Scrollbar(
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
          Text(
            component.title,
            style: TextStyle(
              fontSize: theme.font.fontSizeHeading1,
              fontWeight: FontWeight.w600,
              color: theme.colorText,
            ),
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
          if (component.showcases.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: theme.s(48)),
              child: AntEmpty(description: l10n.demoEmpty),
            ),
          for (final AntdDemoShowcase showcase in component.showcases)
            Padding(
              key: _keyFor(showcase.name),
              padding: EdgeInsets.only(top: theme.s(32)),
              child: _DemoSection(
                componentId: component.id,
                showcase: showcase,
                highlighted: _highlighted == showcase.name,
              ),
            ),
          if (apiEntries.isNotEmpty) ...<Widget>[
            SizedBox(height: theme.s(40)),
            Text(
              l10n.demoApiTitle,
              style: TextStyle(
                fontSize: theme.font.fontSizeHeading3,
                fontWeight: FontWeight.w600,
                color: theme.colorText,
              ),
            ),
            SizedBox(height: theme.s(16)),
            AntdApiTable(entries: apiEntries.values.toList()),
          ],
          SizedBox(height: theme.s(48)),
        ],
      ),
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 320),
      padding: EdgeInsets.all(theme.s(1)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(theme.borderRadiusLG),
        border: Border.all(
          color: widget.highlighted ? theme.colorPrimary : Colors.transparent,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  widget.showcase.title,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeHeading4,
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
          SizedBox(height: theme.s(6)),
          Text(
            widget.showcase.description,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextTertiary,
            ),
          ),
          SizedBox(height: theme.s(16)),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: theme.s(24),
              vertical: theme.s(32),
            ),
            decoration: BoxDecoration(
              color: theme.colorFillQuaternary,
              borderRadius: BorderRadius.circular(theme.borderRadiusLG),
              border: Border.all(color: theme.colorSplit),
            ),
            child: Center(child: widget.showcase.builder(context)),
          ),
          SizedBox(height: theme.s(8)),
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
              SizedBox(width: theme.s(8)),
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
                    padding: EdgeInsets.only(top: theme.s(8)),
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
