import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../router/app_routes.dart';

/// 深链接中间件：隔离 app_links SDK，统一接收外部链接并转发路由。
class AntdDeepLinkManager {
  AntdDeepLinkManager._();

  static final AntdDeepLinkManager instance = AntdDeepLinkManager._();
  static final AppLinks _links = AppLinks();

  GoRouter? _router;
  StreamSubscription<Uri>? _sub;

  /// 初始化：Windows 端首次启动自注册 scheme（后续发布步骤补齐），其余平台空实现。
  Future<void> init() async {}

  void bindRouter(GoRouter router) {
    _router = router;
    _links.getInitialLink().then((uri) {
      if (uri == null) return;
      WidgetsBinding.instance.addPostFrameCallback((_) => _handle(uri));
    });
    _sub = _links.uriLinkStream.listen(_handle);
  }

  void _handle(Uri? uri) {
    if (uri == null || _router == null) return;
    if (uri.scheme != AntdRoutes.deepLinkScheme) return;
    final path = uri.host.isEmpty ? uri.path : '/${uri.host}${uri.path}';
    _router!.go(path);
  }

  void dispose() => _sub?.cancel();
}
