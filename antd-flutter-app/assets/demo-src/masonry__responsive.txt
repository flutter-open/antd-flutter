// @demo: responsive
// @title: 响应式列数
// @description: 根据容器宽度自动调整列数。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return SizedBox(
    height: 240,
    child: AntMasonry(
      responsiveColumns: const AntMasonryResponsive(xs: 1, md: 2, lg: 3),
      gutter: 8,
      verticalGutter: 8,
      children: <Widget>[
        for (var i = 0; i < 6; i++)
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: theme.colorFillSecondary,
              borderRadius: BorderRadius.circular(theme.radius.borderRadius),
            ),
            alignment: Alignment.center,
            child: Text('卡片 ${i + 1}'),
          ),
      ],
    ),
  );
}
