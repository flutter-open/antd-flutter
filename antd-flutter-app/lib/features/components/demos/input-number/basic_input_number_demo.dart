// @demo: basic
// @title: 基本用法
// @description: 通过加减按钮调整数值。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(width: 200, child: AntInputNumber(defaultValue: 3));
}
