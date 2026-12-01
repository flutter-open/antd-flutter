// @demo: basic
// @title: 基本用法
// @description: 在容器中水平垂直居中内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Container(
    height: 160,
    color: AntTheme.of(context).colorFillQuaternary,
    child: const AntAutoCenter(child: AntButton(child: Text('居中内容'))),
  );
}
