import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:antd_flutter_app/app.dart';
import 'package:antd_flutter_app/core/router/app_router.dart';
import 'package:antd_flutter_app/core/router/app_shell.dart';

void main() {
  testWidgets('app boots with antd_flutter_plus', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(
      ProviderScope(child: AntdApp(router: createAppRouter())),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AppShell), findsOneWidget);
  });
}
