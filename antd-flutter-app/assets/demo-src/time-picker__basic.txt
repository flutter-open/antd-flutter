// @demo: basic
// @title: 基本用法
// @description: 点击选择时间。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(width: 240, child: AntTimePicker(placeholder: '请选择时间'));
}
