import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_editor_provider.g.dart';

/// 主题编辑器左侧 Token 分组。
enum ThemeEditorTab {
  /// 色彩
  color,

  /// 尺寸
  size,

  /// 风格
  style,
}

/// 当前 Token 分组。
@riverpod
class ThemeEditorTabController extends _$ThemeEditorTabController {
  @override
  ThemeEditorTab build() => ThemeEditorTab.color;

  void select(ThemeEditorTab tab) => state = tab;
}

/// 预览区独立明暗开关，不影响 App 全局 themeMode。
@riverpod
class ThemeEditorPreviewDark extends _$ThemeEditorPreviewDark {
  @override
  bool build() => false;

  void toggle() => state = !state;
}
