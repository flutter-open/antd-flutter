import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/router/app_navigator.dart';

/// 首页：Hero、核心特性与快速入口。
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final bool wide = AntBreakpoints.isUp(context, AntBreakpoint.md);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: theme.s(wide ? 32 : 16),
        vertical: theme.s(32),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: AntBreakpoint.xl.minWidth.toDouble(),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _Hero(l10n: l10n, theme: theme, wide: wide),
              SizedBox(height: theme.s(wide ? 48 : 32)),
              Text(
                l10n.homeFeaturesTitle,
                style: TextStyle(
                  fontSize: theme.font.fontSizeHeading3,
                  fontWeight: FontWeight.w600,
                  color: theme.colorText,
                ),
              ),
              SizedBox(height: theme.s(16)),
              _FeatureGrid(l10n: l10n, wide: wide),
              SizedBox(height: theme.s(wide ? 48 : 32)),
              Text(
                l10n.homeQuickTitle,
                style: TextStyle(
                  fontSize: theme.font.fontSizeHeading3,
                  fontWeight: FontWeight.w600,
                  color: theme.colorText,
                ),
              ),
              SizedBox(height: theme.s(16)),
              _QuickEntries(l10n: l10n, wide: wide),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.l10n, required this.theme, required this.wide});

  final AppLocalizations l10n;
  final AntThemeData theme;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(theme.s(wide ? 40 : 24)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            theme.colorPrimary.withValues(alpha: 0.14),
            theme.colorBgContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(theme.borderRadiusLG),
        border: Border.all(color: theme.colorSplit),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: theme.s(10),
              vertical: theme.s(4),
            ),
            decoration: BoxDecoration(
              color: theme.colorPrimaryBg,
              borderRadius: BorderRadius.circular(theme.borderRadiusSM),
            ),
            child: Text(
              l10n.homeHeroTag,
              style: TextStyle(
                color: theme.colorPrimary,
                fontSize: theme.font.fontSizeSM,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: theme.s(20)),
          Text(
            l10n.homeHeroTitle,
            style: TextStyle(
              fontSize: wide
                  ? theme.font.fontSizeHeading1
                  : theme.font.fontSizeHeading2,
              height: 1.25,
              fontWeight: FontWeight.w700,
              color: theme.colorText,
            ),
          ),
          SizedBox(height: theme.s(12)),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              l10n.homeHeroSubtitle,
              style: TextStyle(
                fontSize: theme.font.fontSizeLG,
                height: 1.7,
                color: theme.colorTextSecondary,
              ),
            ),
          ),
          SizedBox(height: theme.s(24)),
          Wrap(
            spacing: theme.s(12),
            runSpacing: theme.s(12),
            children: <Widget>[
              AntButton(
                type: AntButtonType.primary,
                size: AntButtonSize.large,
                onTap: () => AntdNavigator.goComponents(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(l10n.homeStart),
                    const SizedBox(width: 8),
                    const AntdIcon(AntIcons.arrowRightOutlined, size: 16),
                  ],
                ),
              ),
              AntButton(
                size: AntButtonSize.large,
                onTap: () => AntdNavigator.goTheme(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const AntdIcon(AntIcons.bgColorsOutlined, size: 16),
                    const SizedBox(width: 8),
                    Text(l10n.homeThemeConfig),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Feature {
  const _Feature(this.icon, this.title, this.description);

  final IconData icon;
  final String title;
  final String description;
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.l10n, required this.wide});

  final AppLocalizations l10n;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final List<_Feature> features = <_Feature>[
      _Feature(
        AntIcons.bgColorsOutlined,
        l10n.homeFeatureThemeTitle,
        l10n.homeFeatureThemeDesc,
      ),
      _Feature(
        AntIcons.appstoreOutlined,
        l10n.homeFeatureComponentsTitle,
        l10n.homeFeatureComponentsDesc,
      ),
      _Feature(
        AntIcons.globalOutlined,
        l10n.homeFeatureI18nTitle,
        l10n.homeFeatureI18nDesc,
      ),
      _Feature(
        AntIcons.mobileOutlined,
        l10n.homeFeatureFoldTitle,
        l10n.homeFeatureFoldDesc,
      ),
      _Feature(
        AntIcons.thunderboltOutlined,
        l10n.homeFeatureWebTitle,
        l10n.homeFeatureWebDesc,
      ),
      _Feature(
        AntIcons.codeOutlined,
        l10n.homeFeatureSourceTitle,
        l10n.homeFeatureSourceDesc,
      ),
    ];

    final int span = wide ? 8 : 24;
    return AntRow(
      gutter: wide ? 16 : 0,
      verticalGutter: wide ? 0 : 12,
      wrap: true,
      children: <Widget>[
        for (final _Feature feature in features)
          AntCol(
            span: span,
            child: Padding(
              padding: EdgeInsets.only(bottom: wide ? 16 : 0),
              child: _FeatureCard(feature: feature),
            ),
          ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature});

  final _Feature feature;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      hoverable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: theme.colorPrimaryBg,
              borderRadius: BorderRadius.circular(theme.borderRadiusLG),
            ),
            child: Center(
              child: AntdIcon(
                feature.icon,
                size: 20,
                color: theme.colorPrimary,
              ),
            ),
          ),
          SizedBox(height: theme.s(16)),
          Text(
            feature.title,
            style: TextStyle(
              fontSize: theme.font.fontSizeLG,
              fontWeight: FontWeight.w600,
              color: theme.colorText,
            ),
          ),
          SizedBox(height: theme.s(8)),
          Text(
            feature.description,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              height: 1.6,
              color: theme.colorTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickEntries extends StatelessWidget {
  const _QuickEntries({required this.l10n, required this.wide});

  final AppLocalizations l10n;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final List<_Feature> entries = <_Feature>[
      _Feature(
        AntIcons.appstoreOutlined,
        l10n.homeQuickComponents,
        l10n.homeQuickComponentsDesc,
      ),
      _Feature(
        AntIcons.bookOutlined,
        l10n.homeQuickDesign,
        l10n.homeQuickDesignDesc,
      ),
      _Feature(
        AntIcons.bugOutlined,
        l10n.homeQuickIssue,
        l10n.homeQuickIssueDesc,
      ),
    ];
    final List<VoidCallback> callbacks = <VoidCallback>[
      () => AntdNavigator.goComponents(context),
      () => AntdNavigator.goDesign(context),
      () => AntdNavigator.goIssue(context),
    ];

    final int span = wide ? 8 : 24;
    return AntRow(
      gutter: wide ? 16 : 0,
      verticalGutter: wide ? 0 : 12,
      wrap: true,
      children: <Widget>[
        for (int i = 0; i < entries.length; i++)
          AntCol(
            span: span,
            child: Padding(
              padding: EdgeInsets.only(bottom: wide ? 0 : 0),
              child: _QuickCard(entry: entries[i], onTap: callbacks[i]),
            ),
          ),
      ],
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({required this.entry, required this.onTap});

  final _Feature entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      hoverable: true,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          AntdIcon(entry.icon, size: 22, color: theme.colorPrimary),
          SizedBox(width: theme.s(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  entry.title,
                  style: TextStyle(
                    fontSize: theme.font.fontSize,
                    fontWeight: FontWeight.w600,
                    color: theme.colorText,
                  ),
                ),
                SizedBox(height: theme.s(4)),
                Text(
                  entry.description,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeSM,
                    color: theme.colorTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          const AntdIcon(AntIcons.arrowRightOutlined, size: 16),
        ],
      ),
    );
  }
}
