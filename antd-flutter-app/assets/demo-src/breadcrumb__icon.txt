// @demo: icon
// @title: 带图标
// @description: 通过 iconBuilder 为面包屑添加图标。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntBreadcrumb<String>(
    items: const <String>['首页', '组件', '面包屑'],
    iconBuilder: (_, String item) =>
        item == '首页' ? const AntdIcon(AntIcons.homeOutlined) : null,
  );
}
