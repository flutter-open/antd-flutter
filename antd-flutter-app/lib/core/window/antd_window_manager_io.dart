import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:screen_retriever/screen_retriever.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';

/// 桌面窗口管理中间件（隔离 window_manager SDK）。
class AntdWindowManager {
  AntdWindowManager._();

  static const Size defaultSize = Size(1280, 800);
  static const Size minSize = Size(960, 600);

  static bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  static Future<void> init() async {
    if (!isDesktop) return;
    await windowManager.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    Size size = defaultSize;
    if (prefs.getBool('window_remember_size') ?? false) {
      final w = prefs.getDouble('window_width');
      final h = prefs.getDouble('window_height');
      if (w != null && h != null) size = Size(w, h);
    }
    await windowManager.waitUntilReadyToShow(
      WindowOptions(
        size: size,
        minimumSize: minSize,
        title: 'AntdFlutterApp',
        center: true,
      ),
      () async {
        await windowManager.show();
        await windowManager.focus();
      },
    );
  }

  static Future<void> applySize(Size size) async {
    if (!isDesktop) return;
    await windowManager.setSize(size);
    await windowManager.center();
  }

  static Future<Size> currentSize() async {
    if (!isDesktop) return defaultSize;
    return windowManager.getSize();
  }

  static Future<Size?> primaryScreenSize() async {
    if (!isDesktop) return null;
    final display = await screenRetriever.getPrimaryDisplay();
    return display.size;
  }

  static Future<void> saveCurrentSize() async {
    if (!isDesktop) return;
    final size = await windowManager.getSize();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('window_width', size.width);
    await prefs.setDouble('window_height', size.height);
  }

  static Future<bool> rememberSize() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('window_remember_size') ?? false;
  }

  static Future<void> setRememberSize(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('window_remember_size', value);
  }
}
