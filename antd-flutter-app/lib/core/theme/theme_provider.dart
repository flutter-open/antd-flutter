import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:antd_flutter_plus/antd_flutter_plus.dart';

part 'theme_provider.g.dart';

/// 主题模式：异步读取 shared_preferences，统一 AsyncNotifier + AsyncValue。
@riverpod
class AntdThemeMode extends _$AntdThemeMode {
  static const String prefsKey = 'antd_theme_mode';

  @override
  Future<ThemeMode> build() async {
    final prefs = await SharedPreferences.getInstance();
    return switch (prefs.getString(prefsKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setMode(ThemeMode mode) async {
    state = AsyncData(mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(prefsKey, switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    });
  }

  Future<void> toggle() async {
    final current = state.value ?? ThemeMode.system;
    await setMode(current == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}

/// 运行时种子覆盖：空覆盖 = 组件库默认种子（#1677ff 等）。
@riverpod
class AntdSeedOverrides extends _$AntdSeedOverrides {
  @override
  AntSeedToken build() => const AntSeedToken();

  void update(String token, Object value) {
    state = switch (token) {
      'colorPrimary' => state.copyWith(colorPrimary: value as String),
      'colorSuccess' => state.copyWith(colorSuccess: value as String),
      'colorWarning' => state.copyWith(colorWarning: value as String),
      'colorError' => state.copyWith(colorError: value as String),
      'colorInfo' => state.copyWith(colorInfo: value as String),
      'colorLink' => state.copyWith(colorLink: value as String),
      'colorTextBase' => state.copyWith(colorTextBase: value as String),
      'colorBgBase' => state.copyWith(colorBgBase: value as String),
      'colorShadow' => state.copyWith(colorShadow: value as String),
      'fontSize' => state.copyWith(fontSize: (value as num).toDouble()),
      'fontFamily' => state.copyWith(fontFamily: value as String),
      'borderRadius' => state.copyWith(borderRadius: (value as num).toDouble()),
      'lineWidth' => state.copyWith(lineWidth: (value as num).toDouble()),
      'controlHeight' => state.copyWith(controlHeight: (value as num).toDouble()),
      'sizeUnit' => state.copyWith(sizeUnit: (value as num).toDouble()),
      'wireframe' => state.copyWith(wireframe: value as bool),
      _ => state,
    };
  }

  void reset() => state = const AntSeedToken();

  Map<String, Object> toJson() => {
        'colorPrimary': state.colorPrimary,
        'colorSuccess': state.colorSuccess,
        'colorWarning': state.colorWarning,
        'colorError': state.colorError,
        'colorInfo': state.colorInfo,
        'colorLink': state.colorLink,
        'colorTextBase': state.colorTextBase,
        'colorBgBase': state.colorBgBase,
        'colorShadow': state.colorShadow,
        'fontSize': state.fontSize,
        'fontFamily': state.fontFamily,
        'borderRadius': state.borderRadius,
        'lineWidth': state.lineWidth,
        'controlHeight': state.controlHeight,
        'sizeUnit': state.sizeUnit,
        'wireframe': state.wireframe,
      };
}
