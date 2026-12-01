// @demo: basic
// @title: 基本用法
// @description: 输入时联想候选内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntAutoComplete<String>(
    placeholder: '输入组件名',
    options: <String>['Button', 'Input', 'Select', 'Table'],
  );
}
