// @demo: basic
// @title: 基本用法
// @description: 页面顶部展示全局提示。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntButton(
    onTap: () => AntMessage.show(
      context,
      const Text('操作成功'),
      type: AntMessageType.success,
    ),
    child: const Text('显示成功提示'),
  );
}
