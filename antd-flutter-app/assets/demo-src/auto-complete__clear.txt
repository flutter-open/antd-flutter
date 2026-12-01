// @demo: clear
// @title: 可清除
// @description: 开启 allowClear 快速清空输入。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntAutoComplete<String>(
    defaultValue: 'Ant',
    allowClear: true,
    placeholder: '输入组件名',
    options: <String>['Ant Design', 'AntV', 'Ant Motion'],
  );
}
