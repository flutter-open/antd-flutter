// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upgrade_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(upgradeManager)
final upgradeManagerProvider = UpgradeManagerProvider._();

final class UpgradeManagerProvider
    extends
        $FunctionalProvider<
          AntdUpgradeManager,
          AntdUpgradeManager,
          AntdUpgradeManager
        >
    with $Provider<AntdUpgradeManager> {
  UpgradeManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'upgradeManagerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$upgradeManagerHash();

  @$internal
  @override
  $ProviderElement<AntdUpgradeManager> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AntdUpgradeManager create(Ref ref) {
    return upgradeManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AntdUpgradeManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AntdUpgradeManager>(value),
    );
  }
}

String _$upgradeManagerHash() => r'3f1d0a06a18e3ff5e7638f490398f9262c9f843a';

@ProviderFor(AntdUpgradeCheck)
final antdUpgradeCheckProvider = AntdUpgradeCheckProvider._();

final class AntdUpgradeCheckProvider
    extends $AsyncNotifierProvider<AntdUpgradeCheck, AntdUpgradeResult?> {
  AntdUpgradeCheckProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdUpgradeCheckProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdUpgradeCheckHash();

  @$internal
  @override
  AntdUpgradeCheck create() => AntdUpgradeCheck();
}

String _$antdUpgradeCheckHash() => r'96d4954cd145c6fceca2e848461c8dd42d47cd30';

abstract class _$AntdUpgradeCheck extends $AsyncNotifier<AntdUpgradeResult?> {
  FutureOr<AntdUpgradeResult?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AntdUpgradeResult?>, AntdUpgradeResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AntdUpgradeResult?>, AntdUpgradeResult?>,
              AsyncValue<AntdUpgradeResult?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(AntdUpgradeDownload)
final antdUpgradeDownloadProvider = AntdUpgradeDownloadProvider._();

final class AntdUpgradeDownloadProvider
    extends $NotifierProvider<AntdUpgradeDownload, AntdDownloadState> {
  AntdUpgradeDownloadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdUpgradeDownloadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdUpgradeDownloadHash();

  @$internal
  @override
  AntdUpgradeDownload create() => AntdUpgradeDownload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AntdDownloadState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AntdDownloadState>(value),
    );
  }
}

String _$antdUpgradeDownloadHash() =>
    r'dc665f028726b82e02c6a317b7b2ccf0d7309a9f';

abstract class _$AntdUpgradeDownload extends $Notifier<AntdDownloadState> {
  AntdDownloadState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AntdDownloadState, AntdDownloadState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AntdDownloadState, AntdDownloadState>,
              AntdDownloadState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
