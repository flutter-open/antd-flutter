// @demo: basic
// @title: 基本用法
// @description: 可拖拽的悬浮气泡。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 220,
    child: AntFloatingBubble(
      child: const Icon(Icons.add, color: Colors.white),
      onClick: () {},
    ),
  );
}
