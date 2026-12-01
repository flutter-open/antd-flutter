// @demo: max-count
// @title: 限制数量
// @description: 设置 maxCount 限制上传张数。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntImageUploader<String>(maxCount: 3, columns: 3);
}
