// @demo: custom
// @title: 自定义颜色
// @description: 设置主色、副色与边框尺寸。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return AntBorderBeam(
    size: 2,
    colorPrimary: theme.colorSuccess,
    colorSecondary: theme.colorWarning,
    child: const AntCard(child: Text('自定义光效')),
  );
}
