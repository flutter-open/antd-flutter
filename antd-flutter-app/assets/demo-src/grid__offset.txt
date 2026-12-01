// @demo: offset
// @title: 左右偏移
// @description: 通过 offset 设置列左侧的偏移量。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class OffsetGridDemo extends StatelessWidget {
  const OffsetGridDemo({super.key});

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
      child: Text(text),
    );
    return Column(
      children: <Widget>[
        AntRow(
          gutter: 16,
          children: <Widget>[
            AntCol(span: 8, child: box('8')),
            AntCol(span: 8, offset: 8, child: box('8 offset 8')),
          ],
        ),
        const SizedBox(height: 16),
        AntRow(
          gutter: 16,
          children: <Widget>[
            AntCol(span: 8, offset: 8, child: box('8 offset 8')),
            AntCol(span: 8, child: box('8')),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const OffsetGridDemo();
