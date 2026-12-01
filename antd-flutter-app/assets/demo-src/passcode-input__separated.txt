// @demo: separated
// @title: 分隔样式
// @description: 设置 separated 展示独立输入格。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntPasscodeInput(length: 4, separated: true);
}
