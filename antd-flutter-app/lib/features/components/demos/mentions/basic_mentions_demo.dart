// @demo: basic
// @title: 基本用法
// @description: 输入 @ 触发提及选项。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntMentions<String>(
    placeholder: '输入 @ 提及成员',
    options: <String>['张三', '李四', '王五'],
  );
}
