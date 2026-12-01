// @demo: type
// @title: 通知类型
// @description: 成功与错误类型通知。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Wrap(
    spacing: 8,
    children: <Widget>[
      AntButton(
        onTap: () => AntNotification.show(
          context,
          message: '保存成功',
          type: AntNotificationType.success,
        ),
        child: const Text('成功'),
      ),
      AntButton(
        onTap: () => AntNotification.show(
          context,
          message: '保存失败',
          type: AntNotificationType.error,
        ),
        child: const Text('错误'),
      ),
    ],
  );
}
