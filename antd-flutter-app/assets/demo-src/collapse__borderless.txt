// @demo: borderless
// @title: 无边框
// @description: 设置 bordered 为 false 使用无边框样式。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BorderlessCollapseDemo extends StatelessWidget {
  const BorderlessCollapseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCollapse<String>(
      bordered: false,
      items: const <String>['面板一', '面板二'],
      keyOf: (String item) => item,
      labelBuilder: (_, String item, _) => Text(item),
      childBuilder: (_, String item, _) => Text('$item 的内容区域。'),
      defaultActiveKey: const <Object>['面板一'],
    );
  }
}

Widget buildDemo(BuildContext context) => const BorderlessCollapseDemo();
