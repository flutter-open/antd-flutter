// @demo: basic
// @title: 基本用法
// @description: 包含标题、额外操作和内容的卡片。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicCardDemo extends StatelessWidget {
  const BasicCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCard(
      title: const Text('卡片标题'),
      extra: AntLink(text: '更多', onTap: () {}),
      child: const Text('卡片内容'),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicCardDemo();
