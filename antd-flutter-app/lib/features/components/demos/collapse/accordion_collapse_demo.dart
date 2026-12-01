// @demo: accordion
// @title: 手风琴
// @description: 设置 accordion 后同时只展开一个面板。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class AccordionCollapseDemo extends StatelessWidget {
  const AccordionCollapseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCollapse<String>(
      accordion: true,
      items: const <String>['面板一', '面板二', '面板三'],
      keyOf: (String item) => item,
      labelBuilder: (_, String item, _) => Text(item),
      childBuilder: (_, String item, _) => Text('$item 的内容区域。'),
      defaultActiveKey: const <Object>['面板一'],
    );
  }
}

Widget buildDemo(BuildContext context) => const AccordionCollapseDemo();
