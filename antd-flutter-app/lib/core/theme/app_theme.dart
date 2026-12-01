import 'package:antd_flutter_plus/antd_flutter_plus.dart';

/// 亮色主题数据：种子经组件库派生链生成完整 token。
AntThemeData buildLightTheme(AntSeedToken seed) =>
    AntThemeData.light(seed: seed);

/// 暗色主题数据。
AntThemeData buildDarkTheme(AntSeedToken seed) => AntThemeData.dark(seed: seed);

/// 供主题编辑器预览区使用的指定明暗主题（不写回全局）。
AntThemeData buildPreviewTheme(AntSeedToken seed, {required bool isDark}) =>
    isDark ? AntThemeData.dark(seed: seed) : AntThemeData.light(seed: seed);
