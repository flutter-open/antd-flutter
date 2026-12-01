// @demo: basic
// @title: 基本用法
// @description: 可以同时展开多个面板，适合信息分组。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicCollapseDemo extends StatelessWidget {
  const BasicCollapseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCollapse<String>(
      items: const <String>['面板一', '面板二', '面板三'],
      keyOf: (String item) => item,
      labelBuilder: (_, String item, _) => Text(item),
      childBuilder: (_, String item, _) => Text('$item 的内容区域。'),
      defaultActiveKey: const <Object>['面板一'],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicCollapseDemo();
