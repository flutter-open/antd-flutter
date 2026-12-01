// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_editor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 当前 Token 分组。

@ProviderFor(ThemeEditorTabController)
final themeEditorTabControllerProvider = ThemeEditorTabControllerProvider._();

/// 当前 Token 分组。
final class ThemeEditorTabControllerProvider
    extends $NotifierProvider<ThemeEditorTabController, ThemeEditorTab> {
  /// 当前 Token 分组。
  ThemeEditorTabControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'themeEditorTabControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$themeEditorTabControllerHash();

  @$internal
  @override
  ThemeEditorTabController create() => ThemeEditorTabController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemeEditorTab value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemeEditorTab>(value),
    );
  }
}

String _$themeEditorTabControllerHash() =>
    r'2ea0336d5994dcd6f66c58eff974087843a7c629';

/// 当前 Token 分组。

abstract class _$ThemeEditorTabController extends $Notifier<ThemeEditorTab> {
  ThemeEditorTab build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ThemeEditorTab, ThemeEditorTab>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ThemeEditorTab, ThemeEditorTab>,
              ThemeEditorTab,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 预览区独立明暗开关，不影响 App 全局 themeMode。

@ProviderFor(ThemeEditorPreviewDark)
final themeEditorPreviewDarkProvider = ThemeEditorPreviewDarkProvider._();

/// 预览区独立明暗开关，不影响 App 全局 themeMode。
final class ThemeEditorPreviewDarkProvider
    extends $NotifierProvider<ThemeEditorPreviewDark, bool> {
  /// 预览区独立明暗开关，不影响 App 全局 themeMode。
  ThemeEditorPreviewDarkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'themeEditorPreviewDarkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$themeEditorPreviewDarkHash();

  @$internal
  @override
  ThemeEditorPreviewDark create() => ThemeEditorPreviewDark();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$themeEditorPreviewDarkHash() =>
    r'bd6b45b52e80eda32686dbabe5105f29d3c97aa9';

/// 预览区独立明暗开关，不影响 App 全局 themeMode。

abstract class _$ThemeEditorPreviewDark extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
