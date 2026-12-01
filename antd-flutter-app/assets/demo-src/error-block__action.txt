// @demo: action
// @title: 操作
// @description: 在错误块中提供重试操作。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntErrorBlock(
    status: AntErrorBlockStatus.disconnected,
    title: '网络连接失败',
    description: '请检查网络设置。',
    children: AntButton(
      type: AntButtonType.primary,
      onTap: () {},
      child: const Text('重新加载'),
    ),
  );
}
