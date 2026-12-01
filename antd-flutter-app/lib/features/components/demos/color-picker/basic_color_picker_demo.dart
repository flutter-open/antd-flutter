// @demo: basic
// @title: 基本用法
// @description: 选择颜色并显示色值。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntColorPicker(defaultValue: '#1677ff', showText: true);
}
