// @demo: basic
// @title: 基本用法
// @description: 使用 24 栅格系统，通过 span 设置列宽。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicGridDemo extends StatelessWidget {
  const BasicGridDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    Widget box(String text) => Container(
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorPrimaryBg,
        borderRadius: BorderRadius.circular(theme.borderRadius),
      ),
      child: AntText(text: text, type: AntTypographyType.secondary),
    );
    return AntRow(
      gutter: 16,
      children: <Widget>[
        AntCol(span: 6, child: box('6')),
        AntCol(span: 6, child: box('6')),
        AntCol(span: 6, child: box('6')),
        AntCol(span: 6, child: box('6')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicGridDemo();
