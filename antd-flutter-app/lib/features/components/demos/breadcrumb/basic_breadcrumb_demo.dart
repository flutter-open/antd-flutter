// @demo: basic
// @title: 基本用法
// @description: 展示当前页面在层级中的位置。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntBreadcrumb<String>(items: <String>['首页', '组件', '按钮']);
}
