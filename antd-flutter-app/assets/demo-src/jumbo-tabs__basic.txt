// @demo: basic
// @title: 基本用法
// @description: 大号标签页，带描述信息。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntJumboTabs<String>(
    items: const <String>['基础设置', '高级设置'],
    defaultActiveKey: '基础设置',
    descriptionBuilder: (_, String item, int index) =>
        Text(item == '基础设置' ? '常用配置项' : '仅管理员可见'),
  );
}
