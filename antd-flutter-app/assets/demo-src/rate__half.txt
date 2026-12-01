// @demo: half
// @title: 半星
// @description: 设置 allowHalf 支持半星评分。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntRate(defaultValue: 3.5, allowHalf: true);
}
