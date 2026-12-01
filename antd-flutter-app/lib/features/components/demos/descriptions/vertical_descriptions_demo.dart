// @demo: vertical
// @title: 垂直布局
// @description: 设置 layout 为 vertical，标签显示在内容上方。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class VerticalDescriptionsDemo extends StatelessWidget {
  const VerticalDescriptionsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    const items = <MapEntry<String, String>>[
      MapEntry('订单号', '202612020001'),
      MapEntry('下单时间', '2026-12-02 01:00'),
      MapEntry('支付方式', '在线支付'),
      MapEntry('订单状态', '已发货'),
    ];
    return AntDescriptions<MapEntry<String, String>>(
      bordered: true,
      column: 1,
      layout: AntDescriptionsLayout.vertical,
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

Widget buildDemo(BuildContext context) => const VerticalDescriptionsDemo();
