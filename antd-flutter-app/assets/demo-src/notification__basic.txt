// @demo: basic
// @title: 基本用法
// @description: 右上角展示通知卡片。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntButton(
    onTap: () => AntNotification.show(
      context,
      title: '新版本可用',
      description: '当前版本 1.0.0，最新版本 1.1.0。',
    ),
    child: const Text('显示通知'),
  );
}
