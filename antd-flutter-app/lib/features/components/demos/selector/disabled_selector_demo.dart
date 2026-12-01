// @demo: disabled
// @title: 禁用选项
// @description: 通过 disabledOf 禁用单个选项。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntSelector<String>(
    options: const <String>['基础版', '专业版', '旗舰版'],
    defaultValue: const <String>['基础版'],
    disabledOf: (item) => item == '旗舰版',
    columns: 3,
  );
}
