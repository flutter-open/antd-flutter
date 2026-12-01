// @demo: basic
// @title: 基本用法
// @description: 通过 items 与 childBuilder 构建选项卡内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicTabsDemo extends StatelessWidget {
  const BasicTabsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntTabs<String>(
        items: const <String>['Tab 1', 'Tab 2', 'Tab 3'],
        keyOf: (String item) => item,
        labelBuilder: (_, String item, _) => Text(item),
        childBuilder: (_, String item, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Content of $item'),
        ),
        defaultActiveKey: 'Tab 1',
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicTabsDemo();
