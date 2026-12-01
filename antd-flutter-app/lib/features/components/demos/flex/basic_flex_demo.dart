// @demo: basic
// @title: 基本用法
// @description: 通过 justify 控制主轴上的对齐方式。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicFlexDemo extends StatelessWidget {
  const BasicFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    Widget box(String text) => Container(
      width: 72,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorPrimaryBg,
        borderRadius: BorderRadius.circular(theme.borderRadius),
      ),
      child: Text(text, style: TextStyle(color: theme.colorPrimary)),
    );
    return AntFlex(
      justify: AntFlexJustify.spaceBetween,
      children: <Widget>[box('1'), box('2'), box('3')],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicFlexDemo();
