// @demo: gutter
// @title: 区块间隔
// @description: 通过 gutter 设置列之间的水平间距，verticalGutter 设置换行后的垂直间距。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GutterGridDemo extends StatelessWidget {
  const GutterGridDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    Widget box(int index) => Container(
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorPrimaryBg,
        borderRadius: BorderRadius.circular(theme.borderRadius),
      ),
      child: Text('col-$index'),
    );
    return AntRow(
      gutter: 16,
      verticalGutter: 16,
      wrap: true,
      children: <Widget>[
        for (int i = 0; i < 6; i++) AntCol(span: 8, child: box(i)),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const GutterGridDemo();
