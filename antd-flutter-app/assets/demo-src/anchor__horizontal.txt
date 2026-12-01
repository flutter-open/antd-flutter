// @demo: horizontal
// @title: 水平方向
// @description: 设置 direction 为 horizontal。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntAnchor<String>(
    direction: AntAnchorDirection.horizontal,
    items: <String>['概览', 'API', '示例'],
  );
}
