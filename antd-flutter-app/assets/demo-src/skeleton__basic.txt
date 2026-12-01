// @demo: basic
// @title: 基本用法
// @description: 在内容加载前展示占位骨架。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: double.infinity,
    child: AntSkeleton(loading: true),
  );
}
