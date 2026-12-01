// @demo: basic
// @title: 基本结构
// @description: 典型的页面结构：顶部、内容、底部。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicLayoutDemo extends StatelessWidget {
  const BasicLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: AntLayout(
        header: const AntLayoutHeader(child: Text('Header')),
        content: const AntLayoutContent(
          padding: EdgeInsets.all(16),
          child: Text('Content'),
        ),
        footer: const AntLayoutFooter(child: Text('Footer')),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicLayoutDemo();
