// @demo: basic
// @title: 基本用法
// @description: 展示通知栏。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntNoticeBar(content: '系统将于今晚 23:00 进行维护，请提前保存工作。');
}
