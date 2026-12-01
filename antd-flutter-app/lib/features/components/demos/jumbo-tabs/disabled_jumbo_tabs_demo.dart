// @demo: disabled
// @title: 禁用选项
// @description: 禁用部分标签页。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntJumboTabs<String>(
    items: const <String>['概览', '报表', '实验'],
    defaultActiveKey: '概览',
    disabledOf: (item) => item == '实验',
    descriptionBuilder: (_, String item, int index) => Text('$item 说明'),
  );
}
