import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_preview_provider.g.dart';

/// 桌面端 Web 是否以移动端视口预览当前应用。
@riverpod
class AntdDevicePreviewEnabled extends _$AntdDevicePreviewEnabled {
  @override
  bool build() => false;

  void toggle() => state = !state;
}
