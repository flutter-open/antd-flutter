// @demo: disabled
// @title: 禁用
// @description: 禁用后不可调整数值。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntStepper(defaultValue: 2, disabled: true);
}
