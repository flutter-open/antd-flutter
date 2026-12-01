// @demo: basic
// @title: 基本用法
// @description: 侧边导航，用于页面内分类切换。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 220,
    child: AntSideBar<String>(
      items: const <String>['消息', '通讯录', '设置'],
      defaultActiveKey: '消息',
      titleBuilder: (_, String item, int index) => Text(item),
    ),
  );
}
