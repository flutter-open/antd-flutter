import 'dart:convert';

import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import 'theme_editor_provider.dart';

/// 主题编辑器：左侧编辑 Seed Token，右侧独立明暗预览。
class ThemeEditorPage extends ConsumerWidget {
  const ThemeEditorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide = constraints.maxWidth >= 980;
        final Widget editor = _TokenEditorPanel(l10n: l10n);
        final Widget preview = _PreviewPanel(l10n: l10n);
        if (!wide) {
          return ListView(
            padding: EdgeInsets.all(theme.s(16)),
            children: <Widget>[
              SizedBox(height: 620, child: editor),
              SizedBox(height: theme.s(24)),
              SizedBox(height: 560, child: preview),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(width: 380, child: editor),
            VerticalDivider(width: 1, color: theme.colorSplit),
            Expanded(
              child: ColoredBox(color: theme.colorBgLayout, child: preview),
            ),
          ],
        );
      },
    );
  }
}

class _TokenEditorPanel extends ConsumerWidget {
  const _TokenEditorPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AntThemeData theme = AntTheme.of(context);
    final AntSeedToken seed = ref.watch(antdSeedOverridesProvider);
    final ThemeEditorTab tab = ref.watch(themeEditorTabControllerProvider);
    return ColoredBox(
      color: theme.colorBgContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(
              theme.s(20),
              theme.s(20),
              theme.s(20),
              theme.s(8),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    l10n.themeEditorTitle,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeHeading3,
                      fontWeight: FontWeight.w600,
                      color: theme.colorText,
                    ),
                  ),
                ),
                AntTag(
                  color: AntTagColor.processing,
                  child: l10n.themeEditorGlobal,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: theme.s(20)),
            child: Text(
              l10n.themeEditorSubtitle,
              style: TextStyle(
                fontSize: theme.font.fontSizeSM,
                color: theme.colorTextTertiary,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(theme.s(20)),
            child: AntSegmented<ThemeEditorTab>(
              block: true,
              size: AntSegmentedSize.small,
              options: const <ThemeEditorTab>[
                ThemeEditorTab.color,
                ThemeEditorTab.size,
                ThemeEditorTab.style,
              ],
              value: tab,
              labelOf: (ThemeEditorTab value) => switch (value) {
                ThemeEditorTab.color => l10n.themeEditorTabColor,
                ThemeEditorTab.size => l10n.themeEditorTabSize,
                ThemeEditorTab.style => l10n.themeEditorTabStyle,
              },
              onChange: (ThemeEditorTab value) => ref
                  .read(themeEditorTabControllerProvider.notifier)
                  .select(value),
            ),
          ),
          Divider(height: 1, color: theme.colorSplit),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: theme.s(20),
                vertical: theme.s(8),
              ),
              children: switch (tab) {
                ThemeEditorTab.color => _buildColorRows(theme, seed, ref),
                ThemeEditorTab.size => _buildSizeRows(theme, seed, ref, l10n),
                ThemeEditorTab.style => _buildStyleRows(theme, seed, ref, l10n),
              },
            ),
          ),
          Divider(height: 1, color: theme.colorSplit),
          Padding(
            padding: EdgeInsets.all(theme.s(20)),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: AntButton(
                    onTap: () =>
                        ref.read(antdSeedOverridesProvider.notifier).reset(),
                    child: Text(l10n.themeEditorReset),
                  ),
                ),
                SizedBox(width: theme.s(12)),
                Expanded(
                  child: AntButton(
                    type: AntButtonType.primary,
                    onTap: () => _exportSeed(context, ref, l10n),
                    child: Text(l10n.themeEditorExport),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildColorRows(
    AntThemeData theme,
    AntSeedToken seed,
    WidgetRef ref,
  ) {
    final List<(String, String, String)> colors = <(String, String, String)>[
      (
        'colorPrimary',
        l10n.themeEditorColorPrimary,
        _pick(seed.colorPrimary, theme.colorPrimary),
      ),
      (
        'colorSuccess',
        l10n.themeEditorColorSuccess,
        _pick(seed.colorSuccess, theme.colorSuccess),
      ),
      (
        'colorWarning',
        l10n.themeEditorColorWarning,
        _pick(seed.colorWarning, theme.colorWarning),
      ),
      (
        'colorError',
        l10n.themeEditorColorError,
        _pick(seed.colorError, theme.colorError),
      ),
      (
        'colorInfo',
        l10n.themeEditorColorInfo,
        _pick(seed.colorInfo, theme.colorInfo),
      ),
      (
        'colorLink',
        l10n.themeEditorColorLink,
        _pick(seed.colorLink, theme.colorLink),
      ),
      (
        'colorTextBase',
        l10n.themeEditorColorTextBase,
        _pick(seed.colorTextBase, theme.colorText),
      ),
      (
        'colorBgBase',
        l10n.themeEditorColorBgBase,
        _pick(seed.colorBgBase, theme.colorBgBase),
      ),
    ];
    return <Widget>[
      for (final (String token, String label, String value) in colors)
        _TokenRow(
          label: label,
          token: token,
          theme: theme,
          control: SizedBox(
            width: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Flexible(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: theme.fontFamilyCode,
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorTextSecondary,
                    ),
                  ),
                ),
                SizedBox(width: theme.s(8)),
                AntColorPicker(
                  value: value,
                  size: AntColorPickerSize.small,
                  onChange: (String? color) {
                    if (color != null) {
                      ref
                          .read(antdSeedOverridesProvider.notifier)
                          .update(token, color);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
    ];
  }

  List<Widget> _buildSizeRows(
    AntThemeData theme,
    AntSeedToken seed,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final List<(String, String, double, double, double)> sizes =
        <(String, String, double, double, double)>[
          ('fontSize', l10n.themeEditorFontSize, seed.fontSize, 10, 24),
          (
            'borderRadius',
            l10n.themeEditorBorderRadius,
            seed.borderRadius,
            0,
            24,
          ),
          (
            'controlHeight',
            l10n.themeEditorControlHeight,
            seed.controlHeight,
            24,
            56,
          ),
          ('sizeUnit', l10n.themeEditorSizeUnit, seed.sizeUnit, 2, 8),
          ('lineWidth', l10n.themeEditorLineWidth, seed.lineWidth, 0.5, 4),
        ];
    return <Widget>[
      for (final (
            String token,
            String label,
            double value,
            double min,
            double max,
          )
          in sizes)
        _TokenRow(
          label: label,
          token: token,
          theme: theme,
          stacked: true,
          control: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  value.toStringAsFixed(value % 1 == 0 ? 0 : 1),
                  style: TextStyle(
                    fontFamily: theme.fontFamilyCode,
                    fontSize: theme.font.fontSizeSM,
                    color: theme.colorTextSecondary,
                  ),
                ),
              ),
              AntSlider(
                value: value,
                min: min,
                max: max,
                step: 0.5,
                onChange: (double next) => ref
                    .read(antdSeedOverridesProvider.notifier)
                    .update(token, next),
              ),
            ],
          ),
        ),
    ];
  }

  List<Widget> _buildStyleRows(
    AntThemeData theme,
    AntSeedToken seed,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    return <Widget>[
      _TokenRow(
        label: l10n.themeEditorWireframe,
        token: 'wireframe',
        theme: theme,
        control: AntSwitch(
          checked: seed.wireframe,
          onChange: (bool value) => ref
              .read(antdSeedOverridesProvider.notifier)
              .update('wireframe', value),
        ),
      ),
      _TokenRow(
        label: l10n.themeEditorFocusOutline,
        token: 'focusOutline',
        theme: theme,
        control: AntSwitch(
          checked: seed.focusOutline,
          onChange: (bool value) => ref
              .read(antdSeedOverridesProvider.notifier)
              .update('focusOutline', value),
        ),
      ),
      _TokenRow(
        label: l10n.themeEditorFontFamily,
        token: 'fontFamily',
        theme: theme,
        stacked: true,
        control: AntInput(
          value: seed.fontFamily,
          size: AntInputSize.small,
          onChange: (String value) => ref
              .read(antdSeedOverridesProvider.notifier)
              .update('fontFamily', value),
        ),
      ),
    ];
  }

  void _exportSeed(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    final String json = const JsonEncoder.withIndent('  ')
        .convert(ref.read(antdSeedOverridesProvider.notifier).toJson());
    Clipboard.setData(ClipboardData(text: json));
    AntMessage.show(
      context,
      Text(l10n.themeEditorCopied),
      type: AntMessageType.success,
    );
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        final AntThemeData theme = AntTheme.of(context);
        return Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560, maxHeight: 520),
            child: Padding(
              padding: EdgeInsets.all(theme.s(20)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    l10n.themeEditorExportTitle,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeHeading4,
                      fontWeight: FontWeight.w600,
                      color: theme.colorText,
                    ),
                  ),
                  SizedBox(height: theme.s(8)),
                  Text(
                    l10n.themeEditorExportHint,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorTextTertiary,
                    ),
                  ),
                  SizedBox(height: theme.s(12)),
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.all(theme.s(12)),
                      decoration: BoxDecoration(
                        color: theme.colorFillQuaternary,
                        borderRadius: BorderRadius.circular(theme.borderRadius),
                        border: Border.all(color: theme.colorSplit),
                      ),
                      child: SingleChildScrollView(
                        child: SelectableText(
                          json,
                          style: TextStyle(
                            fontFamily: theme.fontFamilyCode,
                            fontSize: theme.font.fontSizeSM,
                            height: 1.5,
                            color: theme.colorText,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: theme.s(16)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      AntButton(
                        onTap: () => Navigator.of(context).pop(),
                        child: Text(l10n.demoClose),
                      ),
                      SizedBox(width: theme.s(8)),
                      AntButton(
                        type: AntButtonType.primary,
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: json));
                          AntMessage.show(
                            context,
                            Text(l10n.themeEditorCopied),
                            type: AntMessageType.success,
                          );
                        },
                        child: Text(l10n.themeEditorCopyJson),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TokenRow extends StatelessWidget {
  const _TokenRow({
    required this.label,
    required this.token,
    required this.theme,
    required this.control,
    this.stacked = false,
  });

  final String label;
  final String token;
  final AntThemeData theme;
  final Widget control;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final Widget labelBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            fontSize: theme.font.fontSize,
            color: theme.colorText,
          ),
        ),
        SizedBox(height: theme.s(2)),
        Text(
          token,
          style: TextStyle(
            fontFamily: theme.fontFamilyCode,
            fontSize: theme.font.fontSizeSM,
            color: theme.colorTextTertiary,
          ),
        ),
      ],
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: theme.s(12)),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                labelBlock,
                SizedBox(height: theme.s(8)),
                control,
              ],
            )
          : Row(
              children: <Widget>[
                Expanded(child: labelBlock),
                SizedBox(width: theme.s(12)),
                control,
              ],
            ),
    );
  }
}

class _PreviewPanel extends ConsumerWidget {
  const _PreviewPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AntSeedToken seed = ref.watch(antdSeedOverridesProvider);
    final bool isDark = ref.watch(themeEditorPreviewDarkProvider);
    final AntThemeData previewData = buildPreviewTheme(seed, isDark: isDark);
    return AntTheme(
      data: previewData,
      child: Theme(
        data: previewData.toThemeData(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ColoredBox(
              color: previewData.colorBgLayout,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  previewData.s(24),
                  previewData.s(20),
                  previewData.s(24),
                  previewData.s(12),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.themeEditorPreview,
                        style: TextStyle(
                          fontSize: previewData.font.fontSizeHeading3,
                          fontWeight: FontWeight.w600,
                          color: previewData.colorText,
                        ),
                      ),
                    ),
                    AntSegmented<bool>(
                      size: AntSegmentedSize.small,
                      options: const <bool>[false, true],
                      value: isDark,
                      labelOf: (bool value) =>
                          value ? l10n.themeEditorDark : l10n.themeEditorLight,
                      onChange: (_) => ref
                          .read(themeEditorPreviewDarkProvider.notifier)
                          .toggle(),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ColoredBox(
                color: previewData.colorBgLayout,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(previewData.s(24)),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: _PreviewContent(l10n: l10n),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewContent extends StatelessWidget {
  const _PreviewContent({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntCard(
          title: Text(l10n.themeEditorPreviewCard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.themeEditorPreviewParagraph,
                style: TextStyle(
                  fontSize: theme.font.fontSize,
                  height: 1.7,
                  color: theme.colorTextSecondary,
                ),
              ),
              SizedBox(height: theme.s(16)),
              AntSpace(
                wrap: true,
                children: <Widget>[
                  AntButton(
                    type: AntButtonType.primary,
                    onTap: () {},
                    child: const Text('Primary'),
                  ),
                  AntButton(onTap: () {}, child: const Text('Default')),
                  AntButton(
                    type: AntButtonType.dashed,
                    onTap: () {},
                    child: const Text('Dashed'),
                  ),
                  AntButton(
                    type: AntButtonType.text,
                    onTap: () {},
                    child: const Text('Text'),
                  ),
                  AntButton(
                    type: AntButtonType.link,
                    onTap: () {},
                    child: const Text('Link'),
                  ),
                ],
              ),
              SizedBox(height: theme.s(16)),
              AntSpace(
                wrap: true,
                children: <Widget>[
                  const AntTag(child: 'Tag'),
                  AntTag(color: AntTagColor.success, child: 'Success'),
                  AntTag(color: AntTagColor.warning, child: 'Warning'),
                  AntTag(color: AntTagColor.error, child: 'Error'),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: theme.s(16)),
        AntCard(
          title: Text(l10n.themeEditorPreviewForm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AntInput(placeholder: l10n.themeEditorPreviewInput),
              SizedBox(height: theme.s(12)),
              Row(
                children: <Widget>[
                  const AntSwitch(checked: true),
                  SizedBox(width: theme.s(8)),
                  Text(
                    l10n.themeEditorPreviewSwitch,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeSM,
                      color: theme.colorTextSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: theme.s(12)),
              const AntSlider(value: 40, min: 0, max: 100),
              SizedBox(height: theme.s(12)),
              AntAlert(
                type: AntAlertType.success,
                showIcon: true,
                message: l10n.themeEditorPreviewAlert,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String _pick(String seedValue, Color effective) =>
    seedValue.isEmpty ? _hex(effective) : seedValue;

String _hex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
