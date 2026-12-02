// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_preview_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 桌面端 Web 是否以移动端视口预览当前应用。

@ProviderFor(AntdDevicePreviewEnabled)
final antdDevicePreviewEnabledProvider = AntdDevicePreviewEnabledProvider._();

/// 桌面端 Web 是否以移动端视口预览当前应用。
final class AntdDevicePreviewEnabledProvider
    extends $NotifierProvider<AntdDevicePreviewEnabled, bool> {
  /// 桌面端 Web 是否以移动端视口预览当前应用。
  AntdDevicePreviewEnabledProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdDevicePreviewEnabledProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdDevicePreviewEnabledHash();

  @$internal
  @override
  AntdDevicePreviewEnabled create() => AntdDevicePreviewEnabled();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$antdDevicePreviewEnabledHash() =>
    r'cc7309f118efcec82fd0198b13f276d41746d296';

/// 桌面端 Web 是否以移动端视口预览当前应用。

abstract class _$AntdDevicePreviewEnabled extends $Notifier<bool> {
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
