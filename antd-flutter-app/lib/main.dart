import 'package:material_ui/material_ui.dart';
import 'package:antd_flutter_plus/antd_flutter_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final antdTheme = AntThemeData.light();
    return AntTheme(
      data: antdTheme,
      child: MaterialApp(
        theme: antdTheme.toThemeData(),
        home: Scaffold(
          body: Center(
            child: AntButton(
              type: AntButtonType.primary,
              onTap: () {},
              child: const Text('Antd Flutter App 启动成功'),
            ),
          ),
        ),
      ),
    );
  }
}
