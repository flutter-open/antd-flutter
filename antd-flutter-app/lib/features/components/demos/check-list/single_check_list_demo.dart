// @demo: single
// @title: 单选
// @description: 列表形式的单选项。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntCheckList<String>(
    items: const <String>['标准配送', '次日达', '自提'],
    defaultValue: const <String>['标准配送'],
  );
}
