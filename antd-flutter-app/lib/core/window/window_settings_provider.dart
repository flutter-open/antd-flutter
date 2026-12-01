import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'antd_window_manager.dart';

part 'window_settings_provider.g.dart';

class AntdWindowSettings {
  const AntdWindowSettings({
    required this.currentSize,
    required this.screenSize,
    required this.rememberSize,
  });

  final Size currentSize;
  final Size? screenSize;
  final bool rememberSize;

  AntdWindowSettings copyWith({
    Size? currentSize,
    Size? screenSize,
    bool? rememberSize,
  }) => AntdWindowSettings(
    currentSize: currentSize ?? this.currentSize,
    screenSize: screenSize ?? this.screenSize,
    rememberSize: rememberSize ?? this.rememberSize,
  );
}

@riverpod
class AntdWindowSettingsNotifier extends _$AntdWindowSettingsNotifier {
  @override
  Future<AntdWindowSettings> build() async {
    if (!AntdWindowManager.isDesktop) {
      return const AntdWindowSettings(
        currentSize: AntdWindowManager.defaultSize,
        screenSize: null,
        rememberSize: false,
      );
    }
    return AntdWindowSettings(
      currentSize: await AntdWindowManager.currentSize(),
      screenSize: await AntdWindowManager.primaryScreenSize(),
      rememberSize: await AntdWindowManager.rememberSize(),
    );
  }

  Future<void> applySize(Size size) async {
    if (!AntdWindowManager.isDesktop) {
      return;
    }
    final Size clamped = Size(
      size.width < AntdWindowManager.minSize.width
          ? AntdWindowManager.minSize.width
          : size.width,
      size.height < AntdWindowManager.minSize.height
          ? AntdWindowManager.minSize.height
          : size.height,
    );
    await AntdWindowManager.applySize(clamped);
    final AntdWindowSettings current =
        state.value ??
        const AntdWindowSettings(
          currentSize: AntdWindowManager.defaultSize,
          screenSize: null,
          rememberSize: false,
        );
    state = AsyncData(current.copyWith(currentSize: clamped));
  }

  Future<void> fitToScreen() async {
    final Size? screen = state.value?.screenSize;
    if (screen == null) {
      return;
    }
    await applySize(Size(screen.width * 0.9, screen.height * 0.9));
  }

  Future<void> setRememberSize(bool value) async {
    await AntdWindowManager.setRememberSize(value);
    if (value) {
      await AntdWindowManager.saveCurrentSize();
    }
    final AntdWindowSettings current =
        state.value ??
        const AntdWindowSettings(
          currentSize: AntdWindowManager.defaultSize,
          screenSize: null,
          rememberSize: false,
        );
    state = AsyncData(current.copyWith(rememberSize: value));
  }

  Future<void> refreshCurrentSize() async {
    if (!AntdWindowManager.isDesktop) {
      return;
    }
    final Size size = await AntdWindowManager.currentSize();
    final AntdWindowSettings current =
        state.value ??
        const AntdWindowSettings(
          currentSize: AntdWindowManager.defaultSize,
          screenSize: null,
          rememberSize: false,
        );
    state = AsyncData(current.copyWith(currentSize: size));
  }
}
