// @demo: basic
// @title: 基本用法
// @description: 为内容添加流动边框光效。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntBorderBeam(child: AntCard(child: Text('流动边框')));
}
