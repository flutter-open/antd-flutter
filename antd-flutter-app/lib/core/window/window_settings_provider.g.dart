// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'window_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AntdWindowSettingsNotifier)
final antdWindowSettingsProvider = AntdWindowSettingsNotifierProvider._();

final class AntdWindowSettingsNotifierProvider
    extends
        $AsyncNotifierProvider<AntdWindowSettingsNotifier, AntdWindowSettings> {
  AntdWindowSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'antdWindowSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$antdWindowSettingsNotifierHash();

  @$internal
  @override
  AntdWindowSettingsNotifier create() => AntdWindowSettingsNotifier();
}

String _$antdWindowSettingsNotifierHash() =>
    r'fc312f72661d2297fddd75568c2bd8a130b846a3';

abstract class _$AntdWindowSettingsNotifier
    extends $AsyncNotifier<AntdWindowSettings> {
  FutureOr<AntdWindowSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AntdWindowSettings>, AntdWindowSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AntdWindowSettings>, AntdWindowSettings>,
              AsyncValue<AntdWindowSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
