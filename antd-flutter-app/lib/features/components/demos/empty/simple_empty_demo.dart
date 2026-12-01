// @demo: simple
// @title: 简单样式
// @description: 使用 simple 图片样式，适合紧凑区域。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SimpleEmptyDemo extends StatelessWidget {
  const SimpleEmptyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntEmpty(image: AntEmptyImage.simple, description: '暂无搜索结果');
  }
}

Widget buildDemo(BuildContext context) => const SimpleEmptyDemo();
