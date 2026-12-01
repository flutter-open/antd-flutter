// @demo: basic
// @title: 基本用法
// @description: 最基础的分割线，支持实线、虚线与点线三种样式。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicDividerDemo extends StatelessWidget {
  const BasicDividerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntText(text: '实线分割线'),
        AntDivider(),
        AntText(text: '虚线分割线'),
        AntDivider(dashed: true),
        AntText(text: '点线分割线'),
        AntDivider(variant: AntDividerVariant.dotted),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicDividerDemo();
