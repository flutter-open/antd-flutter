// @demo: basic
// @title: 基本用法
// @description: 在多个选项间切换。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntSegmented<String>(
    options: const <String>['每日', '每周', '每月'],
    defaultValue: '每日',
    onChange: (_) {},
  );
}
