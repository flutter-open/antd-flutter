// @demo: basic
// @title: 基本用法
// @description: 瀑布流布局，自动填充不等高内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return SizedBox(
    height: 240,
    child: AntMasonry(
      columns: 2,
      gutter: 8,
      verticalGutter: 8,
      children: <Widget>[
        for (var i = 0; i < 6; i++)
          Container(
            height: 60.0 + (i % 3) * 30,
            decoration: BoxDecoration(
              color: theme.colorPrimaryBg,
              borderRadius: BorderRadius.circular(theme.radius.borderRadius),
            ),
            alignment: Alignment.center,
            child: Text('项目 ${i + 1}'),
          ),
      ],
    ),
  );
}
