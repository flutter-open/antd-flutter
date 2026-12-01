// @demo: actions
// @title: 多个操作
// @description: 右侧按顺序排列多个操作图标。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntAppBar(
    automaticallyImplyLeading: false,
    leading: AntdIcon(AntIcons.menuOutlined),
    title: Text('消息中心'),
    actions: <Widget>[
      AntdIcon(AntIcons.searchOutlined),
      AntdIcon(AntIcons.moreOutlined),
    ],
  );
}
