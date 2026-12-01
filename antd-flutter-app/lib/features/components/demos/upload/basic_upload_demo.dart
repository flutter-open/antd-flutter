// @demo: basic
// @title: 基本用法
// @description: 点击选择文件并展示上传列表。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntUpload<String>(uploadButtonText: '选择文件');
}
