import 'package:material_ui/material_ui.dart';

/// Web/移动端空实现，保持与桌面端同名同签名 API。
class AntdWindowManager {
  AntdWindowManager._();

  static const Size defaultSize = Size(1280, 800);
  static const Size minSize = Size(960, 600);

  static bool get isDesktop => false;

  static Future<void> init() async {}

  static Future<void> applySize(Size size) async {}

  static Future<Size> currentSize() async => defaultSize;

  static Future<Size?> primaryScreenSize() async => null;

  static Future<void> saveCurrentSize() async {}

  static Future<bool> rememberSize() async => false;

  static Future<void> setRememberSize(bool value) async {}
}
