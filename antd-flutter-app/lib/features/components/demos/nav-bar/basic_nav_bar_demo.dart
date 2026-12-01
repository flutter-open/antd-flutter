// @demo: basic
// @title: 基本用法
// @description: 页面级导航栏，支持返回与右侧操作。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntNavBar(
    right: AntdIcon(AntIcons.moreOutlined),
    child: Text('页面标题'),
  );
}
