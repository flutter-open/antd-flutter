// @demo: position
// @title: 位置
// @description: 通过 tabPosition 设置页签在左侧。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PositionTabsDemo extends StatelessWidget {
  const PositionTabsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 180,
      child: AntTabs<String>(
        tabPosition: AntTabPosition.left,
        items: const <String>['Tab 1', 'Tab 2', 'Tab 3'],
        keyOf: (String item) => item,
        labelBuilder: (_, String item, _) => Text(item),
        childBuilder: (_, String item, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Content of $item'),
        ),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const PositionTabsDemo();
