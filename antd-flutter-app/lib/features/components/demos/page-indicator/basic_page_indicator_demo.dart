// @demo: basic
// @title: 基本用法
// @description: 展示当前页与总页数。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntPageIndicator(total: 5, current: 2);
}
