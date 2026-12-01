// @demo: card
// @title: 卡片式页签
// @description: 设置 type 为 card 展示卡片式页签。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class CardTabsDemo extends StatelessWidget {
  const CardTabsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntTabs<String>(
        type: AntTabsType.card,
        items: const <String>['Tab 1', 'Tab 2', 'Tab 3'],
        keyOf: (String item) => item,
        labelBuilder: (_, String item, _) => Text(item),
        childBuilder: (_, String item, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Content of $item'),
        ),
        defaultActiveKey: 'Tab 2',
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const CardTabsDemo();
