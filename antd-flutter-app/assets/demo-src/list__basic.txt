// @demo: basic
// @title: 基本用法
// @description: 渲染一组列表项。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  const items = <String>['设计原则', '组件规范', '开发指南'];
  return AntList<String>(
    items: items,
    itemBuilder: (context, item, index) => AntListItem(content: Text(item)),
  );
}
