// @demo: basic
// @title: 基本用法
// @description: 锚点导航，用于长页面定位。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    height: 200,
    child: AntAnchor<String>(items: <String>['设计原则', '色彩', '字体', '间距']),
  );
}
