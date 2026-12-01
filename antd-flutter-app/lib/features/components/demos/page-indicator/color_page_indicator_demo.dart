// @demo: color
// @title: 自定义颜色
// @description: 设置指示点与激活点颜色。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return AntPageIndicator(
    total: 4,
    current: 1,
    dotColor: theme.colorFill,
    activeDotColor: theme.colorSuccess,
  );
}
