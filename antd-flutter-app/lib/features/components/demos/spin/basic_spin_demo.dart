// @demo: basic
// @title: 基本用法
// @description: 区域加载状态。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    height: 160,
    child: AntSpin(
      tip: '加载中...',
      child: AntCard(child: Text('内容区域')),
    ),
  );
}
