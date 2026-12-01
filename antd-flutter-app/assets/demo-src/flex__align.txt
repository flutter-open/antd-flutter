// @demo: align
// @title: 对齐方式
// @description: 通过 align 控制交叉轴上的对齐方式。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class AlignFlexDemo extends StatelessWidget {
  const AlignFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    Widget box(double height, String text) => Container(
      width: 72,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorFillSecondary,
        borderRadius: BorderRadius.circular(theme.borderRadius),
      ),
      child: Text(text),
    );
    return SizedBox(
      height: 120,
      child: AntFlex(
        align: AntFlexAlign.center,
        gap: const AntFlexGap.all(12),
        children: <Widget>[box(40, '40'), box(72, '72'), box(56, '56')],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const AlignFlexDemo();
