// @demo: basic
// @title: 基本用法
// @description: 验证码输入框，自动唤起数字键盘。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntPasscodeInput(length: 6);
}
