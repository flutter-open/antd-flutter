import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'locale_provider.g.dart';

/// 应用语言：null 表示跟随系统。
@riverpod
class AntdLocale extends _$AntdLocale {
  static const String prefsKey = 'antd_locale';

  @override
  Future<Locale?> build() async {
    final prefs = await SharedPreferences.getInstance();
    return switch (prefs.getString(prefsKey)) {
      'zh' => const Locale('zh'),
      'zh_TW' => const Locale('zh', 'TW'),
      'en' => const Locale('en'),
      _ => null,
    };
  }

  Future<void> setLocale(Locale? locale) async {
    state = AsyncData(locale);
    final prefs = await SharedPreferences.getInstance();
    final value = locale == null
        ? 'system'
        : locale.countryCode == null
            ? locale.languageCode
            : '${locale.languageCode}_${locale.countryCode}';
    await prefs.setString(prefsKey, value);
  }
}
