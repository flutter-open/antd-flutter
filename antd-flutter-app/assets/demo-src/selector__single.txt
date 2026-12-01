// @demo: single
// @title: 单选
// @description: 以卡片形式选择单个选项。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntSelector<String>(
    options: const <String>['设计', '研发', '测试'],
    defaultValue: const <String>['研发'],
    columns: 3,
  );
}
