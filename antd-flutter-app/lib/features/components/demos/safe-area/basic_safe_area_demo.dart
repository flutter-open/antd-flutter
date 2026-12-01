// @demo: basic
// @title: 基本用法
// @description: 自动避让刘海与底部安全区。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntSafeArea(child: AntCard(child: Text('安全区内的内容')));
}
