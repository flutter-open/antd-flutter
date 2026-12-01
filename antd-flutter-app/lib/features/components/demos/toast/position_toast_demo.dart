// @demo: position
// @title: 弹出位置
// @description: 控制 Toast 显示位置。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntButton(
    onTap: () =>
        AntToast.show(context, '已保存到草稿', position: AntToastPosition.bottom),
    child: const Text('底部 Toast'),
  );
}
