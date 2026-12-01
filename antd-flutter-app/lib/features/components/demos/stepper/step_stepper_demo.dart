// @demo: step
// @title: 步长与范围
// @description: 设置 step、min 与 max 限制。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntStepper(defaultValue: 5, step: 5, min: 0, max: 20);
}
