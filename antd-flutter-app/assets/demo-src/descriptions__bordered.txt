// @demo: bordered
// @title: 带边框
// @description: 设置 bordered 后展示表格化边框与灰色标签列。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BorderedDescriptionsDemo extends StatelessWidget {
  const BorderedDescriptionsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    const items = <MapEntry<String, String>>[
      MapEntry('商品名称', 'Ant Design Pro'),
      MapEntry('商品编号', 'A-10086'),
      MapEntry('价格', '¥ 199.00'),
      MapEntry('库存', '128'),
    ];
    return AntDescriptions<MapEntry<String, String>>(
      bordered: true,
      column: 1,
      items: items,
      labelBuilder: (
        BuildContext context,
        MapEntry<String, String> item,
        int index,
      ) => Text(item.key),
      contentBuilder: (
        BuildContext context,
        MapEntry<String, String> item,
        int index,
      ) => Text(item.value),
    );
  }
}

Widget buildDemo(BuildContext context) => const BorderedDescriptionsDemo();
