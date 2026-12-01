// @demo: basic
// @title: 基本用法
// @description: 点击后弹出确认气泡。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntPopconfirm(
    title: '确认删除？',
    description: '删除后不可恢复。',
    onConfirm: () {},
    onCancel: () {},
    child: const AntButton(type: AntButtonType.primary, child: Text('删除')),
  );
}
