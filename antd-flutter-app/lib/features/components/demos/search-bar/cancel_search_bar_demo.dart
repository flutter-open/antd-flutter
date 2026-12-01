// @demo: cancel
// @title: 取消按钮
// @description: 聚焦时显示取消按钮。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntSearchBar(
    placeholder: '搜索',
    showCancelButton: AntSearchBarCancelMode.always,
  );
}
