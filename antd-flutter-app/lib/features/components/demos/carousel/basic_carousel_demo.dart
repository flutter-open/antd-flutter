// @demo: basic
// @title: 基本用法
// @description: 轮播展示多张内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return SizedBox(
    height: 160,
    child: AntCarousel(
      children: <Widget>[
        for (var i = 0; i < 3; i++)
          Container(
            color: theme.colorPrimaryBg,
            alignment: Alignment.center,
            child: Text('轮播内容 ${i + 1}', style: const TextStyle(fontSize: 18)),
          ),
      ],
    ),
  );
}
