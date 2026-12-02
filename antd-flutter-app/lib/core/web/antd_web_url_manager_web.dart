import 'dart:js_interop';

import 'package:flutter_web_plugins/flutter_web_plugins.dart' as web_plugins;

/// Web URL 策略中间件：path URL 策略 + 404.html 重定向恢复。
class AntdWebUrlManager {
  AntdWebUrlManager._();

  static const String _redirectKey = 'antd_web_redirect';

  static void usePathUrlStrategy() {
    web_plugins.usePathUrlStrategy();
  }

  /// 回到应用 base 路径重新加载，兼容 GitHub Pages 子路径部署。
  static void hardReload() {
    _locationAssign(_documentBaseUri);
  }

  static String? consumeRedirectPath() {
    final saved = _sessionStorageGet(_redirectKey.toJS);
    if (saved == null) return null;
    _sessionStorageRemove(_redirectKey.toJS);
    final path = saved.toDart;
    return (path.isEmpty || path == '/') ? null : path;
  }
}

@JS('sessionStorage.getItem')
external JSString? _sessionStorageGet(JSString key);

@JS('sessionStorage.removeItem')
external void _sessionStorageRemove(JSString key);

@JS('document.baseURI')
external JSString get _documentBaseUri;

@JS('location.assign')
external void _locationAssign(JSString url);
