import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/deeplink/antd_deep_link_manager.dart';
import 'core/privacy/privacy_provider.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'core/web/antd_web_url_manager.dart';
import 'core/window/antd_window_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AntdWebUrlManager.usePathUrlStrategy();
  await AntdWindowManager.init();

  final container = ProviderContainer();
  await container.read(antdPrivacyAgreedProvider.notifier).load();
  await AntdDeepLinkManager.instance.init();

  final router = createAppRouter(
    initialLocation:
        AntdWebUrlManager.consumeRedirectPath() ?? AntdRoutes.home,
  );
  AntdDeepLinkManager.instance.bindRouter(router);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: AntdApp(router: router),
    ),
  );
}
