// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 主题模式：异步读取 shared_preferences，统一 AsyncNotifier + AsyncValue。

@ProviderFor(AntdThemeMode)
final antdThemeModeProvider = AntdThemeModeProvider._();

/// 主题模式：异步读取 shared_preferences，统一 AsyncNotifier + AsyncValue。
final class AntdThemeModeProvider
    extends $AsyncNotifierProvider<AntdThemeMode, ThemeMode> {
  /// 主题模式：异步读取 shared_preferences，统一 AsyncNotifier + AsyncValue。
  AntdThemeModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdThemeModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdThemeModeHash();

  @$internal
  @override
  AntdThemeMode create() => AntdThemeMode();
}

String _$antdThemeModeHash() => r'7449c9b29a1b00c253368a289e6ff049ec012d5e';

/// 主题模式：异步读取 shared_preferences，统一 AsyncNotifier + AsyncValue。

abstract class _$AntdThemeMode extends $AsyncNotifier<ThemeMode> {
  FutureOr<ThemeMode> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ThemeMode>, ThemeMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ThemeMode>, ThemeMode>,
              AsyncValue<ThemeMode>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 运行时种子覆盖：空覆盖 = 组件库默认种子（#1677ff 等）。

@ProviderFor(AntdSeedOverrides)
final antdSeedOverridesProvider = AntdSeedOverridesProvider._();

/// 运行时种子覆盖：空覆盖 = 组件库默认种子（#1677ff 等）。
final class AntdSeedOverridesProvider
    extends $NotifierProvider<AntdSeedOverrides, AntSeedToken> {
  /// 运行时种子覆盖：空覆盖 = 组件库默认种子（#1677ff 等）。
  AntdSeedOverridesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdSeedOverridesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdSeedOverridesHash();

  @$internal
  @override
  AntdSeedOverrides create() => AntdSeedOverrides();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AntSeedToken value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AntSeedToken>(value),
    );
  }
}

String _$antdSeedOverridesHash() => r'44968e1d1a6996f1a63e626e5d071bdafdfd72c8';

/// 运行时种子覆盖：空覆盖 = 组件库默认种子（#1677ff 等）。

abstract class _$AntdSeedOverrides extends $Notifier<AntSeedToken> {
  AntSeedToken build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AntSeedToken, AntSeedToken>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AntSeedToken, AntSeedToken>,
              AntSeedToken,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
