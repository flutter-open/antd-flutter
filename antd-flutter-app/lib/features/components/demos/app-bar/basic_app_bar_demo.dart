// @demo: basic
// @title: 基本用法
// @description: 顶部应用栏，展示标题与操作。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntAppBar(
    title: Text('应用标题'),
    actions: <Widget>[AntdIcon(AntIcons.searchOutlined)],
  );
}
