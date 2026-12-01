import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/github_constants.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/l10n/locale_provider.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/window/antd_window_manager.dart';
import '../components/demos/demo_registry.dart';
import 'desktop_settings.dart';
import 'token_settings.dart';
import 'upgrade_section.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  static const String _antdVersion = '1.0.5';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: theme.s(24),
        vertical: theme.s(20),
      ),
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.settingsTitle,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeHeading3,
                    fontWeight: FontWeight.w600,
                    color: theme.colorText,
                  ),
                ),
                SizedBox(height: theme.s(6)),
                Text(
                  l10n.settingsSubtitle,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeSM,
                    color: theme.colorTextTertiary,
                  ),
                ),
                SizedBox(height: theme.s(20)),
                _Section(
                  title: l10n.settingsAppearance,
                  children: <Widget>[
                    _SettingRow(
                      label: l10n.settingsThemeMode,
                      child: const _ThemeModeControl(),
                    ),
                    SizedBox(height: theme.s(16)),
                    _SettingRow(
                      label: l10n.settingsLanguage,
                      child: const _LocaleControl(),
                    ),
                  ],
                ),
                if (AntdWindowManager.isDesktop) ...<Widget>[
                  SizedBox(height: theme.s(16)),
                  _Section(
                    title: l10n.settingsDesktop,
                    children: const <Widget>[DesktopSettings()],
                  ),
                ],
                SizedBox(height: theme.s(16)),
                _Section(
                  title: l10n.settingsGithub,
                  children: const <Widget>[TokenSettings()],
                ),
                SizedBox(height: theme.s(16)),
                _Section(
                  title: l10n.settingsAbout,
                  children: <Widget>[
                    FutureBuilder<PackageInfo>(
                      future: PackageInfo.fromPlatform(),
                      builder:
                          (
                            BuildContext context,
                            AsyncSnapshot<PackageInfo> snapshot,
                          ) {
                            final String version =
                                snapshot.data?.version ?? '—';
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                if (!kIsWeb)
                                  UpgradeSection(currentVersion: version)
                                else
                                  _AboutRow(
                                    label: l10n.settingsVersion,
                                    value: version,
                                  ),
                                SizedBox(height: theme.s(10)),
                                _AboutRow(
                                  label: l10n.settingsAntdVersion,
                                  value: _antdVersion,
                                ),
                                SizedBox(height: theme.s(10)),
                                _AboutRow(
                                  label: l10n.settingsComponentCount,
                                  value: '${antdComponentDemos.length}',
                                ),
                                SizedBox(height: theme.s(10)),
                                _LinkRow(
                                  label: l10n.settingsRepo,
                                  value:
                                      'github.com/${AntdGithubConstants.owner}/'
                                      '${AntdGithubConstants.repo}',
                                  url: AntdGithubConstants.baseUrl,
                                ),
                                SizedBox(height: theme.s(10)),
                                _LinkRow(
                                  label: l10n.settingsPrivacy,
                                  value: l10n.settingsView,
                                  url: AntdGithubConstants.privacyPolicyUrl,
                                ),
                              ],
                            );
                          },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ThemeModeControl extends ConsumerWidget {
  const _ThemeModeControl();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ThemeMode mode =
        ref.watch(antdThemeModeProvider).value ?? ThemeMode.system;
    return AntSegmented<String>(
      value: switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
      options: const <String>['light', 'dark', 'system'],
      labelOf: (String value) => switch (value) {
        'light' => l10n.themeLight,
        'dark' => l10n.themeDark,
        _ => l10n.themeSystem,
      },
      onChange: (String value) {
        ref.read(antdThemeModeProvider.notifier).setMode(switch (value) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        });
      },
    );
  }
}

class _LocaleControl extends ConsumerWidget {
  const _LocaleControl();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final Locale? locale = ref.watch(antdLocaleProvider).value;
    final String value = locale == null
        ? 'system'
        : locale.countryCode == null
        ? locale.languageCode
        : '${locale.languageCode}_${locale.countryCode}';
    return AntSegmented<String>(
      value: value,
      options: const <String>['system', 'zh', 'zh_TW', 'en'],
      labelOf: (String value) => switch (value) {
        'zh' => l10n.languageZh,
        'zh_TW' => l10n.languageZhTw,
        'en' => l10n.languageEn,
        _ => l10n.languageSystem,
      },
      onChange: (String value) {
        ref.read(antdLocaleProvider.notifier).setLocale(switch (value) {
          'zh' => const Locale('zh'),
          'zh_TW' => const Locale('zh', 'TW'),
          'en' => const Locale('en'),
          _ => null,
        });
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      title: Text(
        title,
        style: TextStyle(
          fontSize: theme.font.fontSizeLG,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Row(
      children: <Widget>[
        SizedBox(
          width: 160,
          child: Text(
            label,
            style: TextStyle(
              fontSize: theme.font.fontSize,
              color: theme.colorText,
            ),
          ),
        ),
        Flexible(
          child: Align(alignment: Alignment.centerLeft, child: child),
        ),
      ],
    );
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Row(
      children: <Widget>[
        SizedBox(
          width: 160,
          child: Text(
            label,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextTertiary,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: theme.fontFamilyCode,
            fontSize: theme.font.fontSizeSM,
            color: theme.colorText,
          ),
        ),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.label, required this.value, required this.url});

  final String label;
  final String value;
  final String url;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Row(
      children: <Widget>[
        SizedBox(
          width: 160,
          child: Text(
            label,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextTertiary,
            ),
          ),
        ),
        InkWell(
          onTap: () => launchUrl(Uri.parse(url)),
          child: Text(
            value,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorLink,
            ),
          ),
        ),
      ],
    );
  }
}
