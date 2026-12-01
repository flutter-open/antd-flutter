// @demo: basic
// @title: 基本用法
// @description: 展示错误状态与说明。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntErrorBlock(title: '页面加载失败', description: '请检查网络后重试。');
}
