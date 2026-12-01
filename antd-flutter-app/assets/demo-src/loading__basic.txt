// @demo: basic
// @title: 基本用法
// @description: 展示加载指示器。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const Row(
    children: <Widget>[
      AntLoading(),
      SizedBox(width: 16),
      AntLoading(color: Color(0xFF52C41A), size: 28),
    ],
  );
}
