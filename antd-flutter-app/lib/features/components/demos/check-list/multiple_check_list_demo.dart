// @demo: multiple
// @title: 多选
// @description: 设置 multiple 支持多选。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntCheckList<String>(
    multiple: true,
    items: const <String>['短信通知', '邮件通知', '站内信'],
    defaultValue: const <String>['邮件通知'],
  );
}
