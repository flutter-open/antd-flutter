import 'package:flutter_test/flutter_test.dart';

import 'package:antd_flutter_app/main.dart';

void main() {
  testWidgets('app boots with antd_flutter_plus', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Antd Flutter App 启动成功'), findsOneWidget);
  });
}
