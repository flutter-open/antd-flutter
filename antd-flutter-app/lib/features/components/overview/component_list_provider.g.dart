// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 组件列表搜索词，跨路由保留。

@ProviderFor(ComponentSearchQuery)
final componentSearchQueryProvider = ComponentSearchQueryProvider._();

/// 组件列表搜索词，跨路由保留。
final class ComponentSearchQueryProvider
    extends $NotifierProvider<ComponentSearchQuery, String> {
  /// 组件列表搜索词，跨路由保留。
  ComponentSearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'componentSearchQueryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$componentSearchQueryHash();

  @$internal
  @override
  ComponentSearchQuery create() => ComponentSearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$componentSearchQueryHash() =>
    r'5bd69213544dca18188b206111ff436ee5e3bb7e';

/// 组件列表搜索词，跨路由保留。

abstract class _$ComponentSearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 组件列表滚动偏移，跨路由保留。

@ProviderFor(ComponentListOffset)
final componentListOffsetProvider = ComponentListOffsetProvider._();

/// 组件列表滚动偏移，跨路由保留。
final class ComponentListOffsetProvider
    extends $NotifierProvider<ComponentListOffset, double> {
  /// 组件列表滚动偏移，跨路由保留。
  ComponentListOffsetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'componentListOffsetProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$componentListOffsetHash();

  @$internal
  @override
  ComponentListOffset create() => ComponentListOffset();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$componentListOffsetHash() =>
    r'd07edd035f9a9a6fe20e5082df75ee8b7c096cef';

/// 组件列表滚动偏移，跨路由保留。

abstract class _$ComponentListOffset extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
