// @demo: basic
// @title: 基本用法
// @description: 根据内容生成二维码。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntQRCode(value: 'https://ant.design', size: 160);
}
