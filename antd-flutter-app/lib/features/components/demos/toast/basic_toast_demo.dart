// @demo: basic
// @title: 基本用法
// @description: 居中展示轻提示。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntButton(
    onTap: () => AntToast.show(context, '操作成功'),
    child: const Text('显示 Toast'),
  );
}
