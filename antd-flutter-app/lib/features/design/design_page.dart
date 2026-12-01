import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';

/// 设计指南：原则、色彩、字体、间距与阴影，全部取自当前生效主题。
class DesignPage extends StatefulWidget {
  const DesignPage({super.key});

  @override
  State<DesignPage> createState() => _DesignPageState();
}

class _DesignPageState extends State<DesignPage> {
  final ScrollController _controller = ScrollController();
  final List<GlobalKey> _sectionKeys = List<GlobalKey>.generate(
    5,
    (_) => GlobalKey(),
  );
  int _active = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_syncActiveSection);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_syncActiveSection)
      ..dispose();
    super.dispose();
  }

  void _syncActiveSection() {
    if (!mounted) {
      return;
    }
    final RenderBox? pageBox = context.findRenderObject() as RenderBox?;
    if (pageBox == null) {
      return;
    }
    final double threshold = pageBox.localToGlobal(Offset.zero).dy + 120;
    int next = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final RenderObject? render = _sectionKeys[i].currentContext
          ?.findRenderObject();
      if (render is RenderBox && render.hasSize) {
        final double top = render.localToGlobal(Offset.zero).dy;
        if (top <= threshold) {
          next = i;
        }
      }
    }
    if (next != _active) {
      setState(() => _active = next);
    }
  }

  void _goTo(int index) {
    final BuildContext? target = _sectionKeys[index].currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final List<String> titles = <String>[
      l10n.designNavPrinciples,
      l10n.designNavColor,
      l10n.designNavTypography,
      l10n.designNavSpacing,
      l10n.designNavShadow,
    ];
    final bool wide = AntBreakpoints.isUp(context, AntBreakpoint.lg);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (wide)
          SizedBox(
            width: 208,
            child: ColoredBox(
              color: theme.colorBgContainer,
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: theme.s(24)),
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: theme.s(20)),
                    child: Text(
                      l10n.designTitle,
                      style: TextStyle(
                        fontSize: theme.font.fontSizeLG,
                        fontWeight: FontWeight.w600,
                        color: theme.colorText,
                      ),
                    ),
                  ),
                  SizedBox(height: theme.s(12)),
                  for (int i = 0; i < titles.length; i++)
                    _AnchorItem(
                      label: titles[i],
                      active: i == _active,
                      onTap: () => _goTo(i),
                    ),
                ],
              ),
            ),
          ),
        if (wide) VerticalDivider(width: 1, color: theme.colorSplit),
        Expanded(
          child: Scrollbar(
            controller: _controller,
            child: SingleChildScrollView(
              controller: _controller,
              padding: EdgeInsets.symmetric(
                horizontal: theme.s(24),
                vertical: theme.s(32),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _Section(
                        key: _sectionKeys[0],
                        title: titles[0],
                        child: const _Principles(),
                      ),
                      _Section(
                        key: _sectionKeys[1],
                        title: titles[1],
                        child: const _ColorGuide(),
                      ),
                      _Section(
                        key: _sectionKeys[2],
                        title: titles[2],
                        child: const _TypographyGuide(),
                      ),
                      _Section(
                        key: _sectionKeys[3],
                        title: titles[3],
                        child: const _SpacingGuide(),
                      ),
                      _Section(
                        key: _sectionKeys[4],
                        title: titles[4],
                        child: const _ShadowGuide(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AnchorItem extends StatelessWidget {
  const _AnchorItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: theme.s(20),
          vertical: theme.s(10),
        ),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              width: 2,
              color: active ? theme.colorPrimary : Colors.transparent,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: theme.font.fontSize,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            color: active ? theme.colorPrimary : theme.colorTextSecondary,
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: theme.s(48)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(
              fontSize: theme.font.fontSizeHeading2,
              fontWeight: FontWeight.w600,
              color: theme.colorText,
            ),
          ),
          SizedBox(height: theme.s(16)),
          child,
        ],
      ),
    );
  }
}

class _Principles extends StatelessWidget {
  const _Principles();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final List<(IconData, String, String)> items = <(IconData, String, String)>[
      (
        AntIcons.compassOutlined,
        l10n.designPrincipleNaturalTitle,
        l10n.designPrincipleNaturalDesc,
      ),
      (
        AntIcons.aimOutlined,
        l10n.designPrincipleCertaintyTitle,
        l10n.designPrincipleCertaintyDesc,
      ),
      (
        AntIcons.bulbOutlined,
        l10n.designPrincipleMeaningfulTitle,
        l10n.designPrincipleMeaningfulDesc,
      ),
      (
        AntIcons.riseOutlined,
        l10n.designPrincipleGrowthTitle,
        l10n.designPrincipleGrowthDesc,
      ),
    ];
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double spacing = theme.s(16);
        final int columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 600
            ? 2
            : 1;
        final double cardWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: <Widget>[
            for (final (IconData icon, String title, String desc) in items)
              SizedBox(
                width: cardWidth,
                child: AntCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: theme.colorPrimaryBg,
                          borderRadius: BorderRadius.circular(
                            theme.borderRadius,
                          ),
                        ),
                        child: Center(
                          child: AntdIcon(
                            icon,
                            color: theme.colorPrimary,
                            size: 20,
                          ),
                        ),
                      ),
                      SizedBox(height: theme.s(12)),
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: theme.font.fontSizeLG,
                          fontWeight: FontWeight.w600,
                          color: theme.colorText,
                        ),
                      ),
                      SizedBox(height: theme.s(6)),
                      Text(
                        desc,
                        style: TextStyle(
                          fontSize: theme.font.fontSizeSM,
                          height: 1.7,
                          color: theme.colorTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ColorGuide extends StatelessWidget {
  const _ColorGuide();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final List<(String, Color)> brand = <(String, Color)>[
      ('colorPrimary', theme.colorPrimary),
      ('colorSuccess', theme.colorSuccess),
      ('colorWarning', theme.colorWarning),
      ('colorError', theme.colorError),
      ('colorInfo', theme.colorInfo),
      ('colorLink', theme.colorLink),
    ];
    final List<(String, Color)> neutral = <(String, Color)>[
      ('colorText', theme.colorText),
      ('colorTextSecondary', theme.colorTextSecondary),
      ('colorTextTertiary', theme.colorTextTertiary),
      ('colorBorder', theme.colorBorder),
      ('colorBgContainer', theme.colorBgContainer),
      ('colorBgLayout', theme.colorBgLayout),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.designColorBrand,
          style: TextStyle(
            fontSize: theme.font.fontSize,
            fontWeight: FontWeight.w600,
            color: theme.colorText,
          ),
        ),
        SizedBox(height: theme.s(12)),
        _ColorGrid(items: brand),
        SizedBox(height: theme.s(24)),
        Text(
          l10n.designColorNeutral,
          style: TextStyle(
            fontSize: theme.font.fontSize,
            fontWeight: FontWeight.w600,
            color: theme.colorText,
          ),
        ),
        SizedBox(height: theme.s(12)),
        _ColorGrid(items: neutral),
      ],
    );
  }
}

class _ColorGrid extends StatelessWidget {
  const _ColorGrid({required this.items});

  final List<(String, Color)> items;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return Wrap(
      spacing: theme.s(12),
      runSpacing: theme.s(12),
      children: <Widget>[
        for (final (String token, Color color) in items)
          InkWell(
            onTap: () {
              Clipboard.setData(ClipboardData(text: _hex(color)));
              AntMessage.show(
                context,
                Text(l10n.designColorCopied),
                type: AntMessageType.success,
              );
            },
            child: Container(
              width: 176,
              padding: EdgeInsets.all(theme.s(12)),
              decoration: BoxDecoration(
                color: theme.colorBgContainer,
                borderRadius: BorderRadius.circular(theme.borderRadius),
                border: Border.all(color: theme.colorSplit),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(theme.borderRadiusSM),
                      border: Border.all(color: theme.colorSplit),
                    ),
                  ),
                  SizedBox(height: theme.s(8)),
                  Text(
                    token,
                    style: TextStyle(
                      fontFamily: theme.fontFamilyCode,
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorText,
                    ),
                  ),
                  SizedBox(height: theme.s(2)),
                  Text(
                    _hex(color),
                    style: TextStyle(
                      fontFamily: theme.fontFamilyCode,
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorTextTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _TypographyGuide extends StatelessWidget {
  const _TypographyGuide();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final List<(String, String, TextStyle)>
    rows = <(String, String, TextStyle)>[
      (
        'Heading 1',
        '${theme.font.fontSizeHeading1}px / ${theme.font.lineHeightHeading1.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSizeHeading1,
          height: theme.font.lineHeightHeading1,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
      (
        'Heading 2',
        '${theme.font.fontSizeHeading2}px / ${theme.font.lineHeightHeading2.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSizeHeading2,
          height: theme.font.lineHeightHeading2,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
      (
        'Heading 3',
        '${theme.font.fontSizeHeading3}px / ${theme.font.lineHeightHeading3.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSizeHeading3,
          height: theme.font.lineHeightHeading3,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
      (
        'Heading 4',
        '${theme.font.fontSizeHeading4}px / ${theme.font.lineHeightHeading4.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSizeHeading4,
          height: theme.font.lineHeightHeading4,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
      (
        l10n.designBody,
        '${theme.font.fontSize}px / ${theme.font.lineHeight.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSize,
          height: theme.font.lineHeight,
          color: theme.colorText,
        ),
      ),
      (
        l10n.designSecondary,
        '${theme.font.fontSizeSM}px / ${theme.font.lineHeightSM.toStringAsFixed(2)}',
        TextStyle(
          fontSize: theme.font.fontSizeSM,
          height: theme.font.lineHeightSM,
          color: theme.colorTextSecondary,
        ),
      ),
    ];
    const String sample = 'The quick brown fox jumps over the lazy dog';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final (String label, String meta, TextStyle style) in rows)
          Container(
            padding: EdgeInsets.symmetric(vertical: theme.s(12)),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.colorSplit)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(child: Text(sample, style: style)),
                SizedBox(width: theme.s(16)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: theme.font.fontSizeSM,
                        color: theme.colorText,
                      ),
                    ),
                    Text(
                      meta,
                      style: TextStyle(
                        fontFamily: theme.fontFamilyCode,
                        fontSize: theme.font.fontSizeSM,
                        color: theme.colorTextTertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SpacingGuide extends StatelessWidget {
  const _SpacingGuide();

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    final List<int> steps = <int>[1, 2, 4, 6, 12];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final int step in steps)
          Padding(
            padding: EdgeInsets.symmetric(vertical: theme.s(8)),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 96,
                  child: Text(
                    's($step)',
                    style: TextStyle(
                      fontFamily: theme.fontFamilyCode,
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorText,
                    ),
                  ),
                ),
                Container(
                  width: theme.s(step) * 4,
                  height: 12,
                  decoration: BoxDecoration(
                    color: theme.colorPrimary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(width: theme.s(12)),
                Text(
                  '${theme.s(step).toStringAsFixed(theme.s(step) % 1 == 0 ? 0 : 1)}px',
                  style: TextStyle(
                    fontFamily: theme.fontFamilyCode,
                    fontSize: theme.font.fontSizeSM,
                    color: theme.colorTextTertiary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ShadowGuide extends StatelessWidget {
  const _ShadowGuide();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final List<(String, List<BoxShadow>)> shadows = <(String, List<BoxShadow>)>[
      (l10n.designShadowCard, theme.shadows.boxShadowCard),
      (l10n.designShadowPrimary, theme.shadows.boxShadow),
      (l10n.designShadowSecondary, theme.shadows.boxShadowSecondary),
    ];
    return Wrap(
      spacing: theme.s(24),
      runSpacing: theme.s(24),
      children: <Widget>[
        for (final (String label, List<BoxShadow> shadow) in shadows)
          Container(
            width: 240,
            height: 120,
            decoration: BoxDecoration(
              color: theme.colorBgContainer,
              borderRadius: BorderRadius.circular(theme.borderRadiusLG),
              boxShadow: shadow,
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  color: theme.colorTextSecondary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

String _hex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
