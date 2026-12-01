// @demo: step
// @title: 步长
// @description: 设置分钟步长为 15 分钟。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: 240,
    child: AntTimePicker(minuteStep: 15, placeholder: '请选择时间'),
  );
}
