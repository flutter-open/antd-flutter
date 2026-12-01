// @demo: type
// @title: 提示类型
// @description: 展示信息、警告与错误提示。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Wrap(
    spacing: 8,
    children: <Widget>[
      AntButton(
        onTap: () => AntMessage.show(context, const Text('普通信息')),
        child: const Text('信息'),
      ),
      AntButton(
        onTap: () => AntMessage.show(
          context,
          const Text('警告信息'),
          type: AntMessageType.warning,
        ),
        child: const Text('警告'),
      ),
      AntButton(
        onTap: () => AntMessage.show(
          context,
          const Text('错误信息'),
          type: AntMessageType.error,
        ),
        child: const Text('错误'),
      ),
    ],
  );
}
