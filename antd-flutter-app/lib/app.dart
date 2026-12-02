import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_localizations.dart';
import 'core/l10n/locale_provider.dart';
import 'core/privacy/antd_privacy_dialog.dart';
import 'core/privacy/privacy_provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'shared/widgets/device_preview.dart';

class AntdApp extends ConsumerWidget {
  const AntdApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(antdThemeModeProvider).value ?? ThemeMode.system;
    final seed = ref.watch(antdSeedOverridesProvider);
    final locale = ref.watch(antdLocaleProvider).value;
    final privacyAgreed = ref.watch(antdPrivacyAgreedProvider);
    final light = buildLightTheme(seed);
    final dark = buildDarkTheme(seed);

    Widget wrapAntTheme(BuildContext context, Widget? child) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return AntTheme(
        data: isDark ? dark : light,
        child: AntdDevicePreview(
          child: AntResponsiveInit(
            child: child,
            builder: (_, _, child) => child ?? const SizedBox.shrink(),
          ),
        ),
      );
    }

    final isMobile =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
    if (isMobile && !privacyAgreed) {
      return MaterialApp(
        title: 'AntdFlutterApp',
        theme: light.toThemeData(),
        darkTheme: dark.toThemeData(),
        themeMode: mode,
        locale: locale,
        localizationsDelegates: <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: wrapAntTheme,
        home: const AntdPrivacyDialog(),
      );
    }

    return MaterialApp.router(
      title: 'AntdFlutterApp',
      theme: light.toThemeData(),
      darkTheme: dark.toThemeData(),
      themeMode: mode,
      locale: locale,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: wrapAntTheme,
    );
  }
}
