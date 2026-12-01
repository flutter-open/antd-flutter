// @demo: vertical
// @title: 垂直分割线
// @description: 使用 type 设置为 vertical，在行内分隔相邻内容。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class VerticalDividerDemo extends StatelessWidget {
  const VerticalDividerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Text('文本'),
        const SizedBox(
          height: 24,
          child: AntDivider(type: AntDividerType.vertical),
        ),
        const Text('链接'),
        const SizedBox(
          height: 24,
          child: AntDivider(type: AntDividerType.vertical),
        ),
        const Text('操作'),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const VerticalDividerDemo();
