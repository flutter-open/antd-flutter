// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 应用语言：null 表示跟随系统。

@ProviderFor(AntdLocale)
final antdLocaleProvider = AntdLocaleProvider._();

/// 应用语言：null 表示跟随系统。
final class AntdLocaleProvider
    extends $AsyncNotifierProvider<AntdLocale, Locale?> {
  /// 应用语言：null 表示跟随系统。
  AntdLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdLocaleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdLocaleHash();

  @$internal
  @override
  AntdLocale create() => AntdLocale();
}

String _$antdLocaleHash() => r'05ca59cc0bfeaba12e020711bec31233d9a37fb1';

/// 应用语言：null 表示跟随系统。

abstract class _$AntdLocale extends $AsyncNotifier<Locale?> {
  FutureOr<Locale?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Locale?>, Locale?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Locale?>, Locale?>,
              AsyncValue<Locale?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
