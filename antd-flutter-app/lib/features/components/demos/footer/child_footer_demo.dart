// @demo: child
// @title: 自定义内容
// @description: 通过 child 自定义底部区域。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntFooter(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text('© 2026 Ant Design'),
        SizedBox(width: 12),
        Text('隐私政策'),
      ],
    ),
  );
}
