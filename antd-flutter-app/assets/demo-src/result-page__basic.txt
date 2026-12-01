// @demo: basic
// @title: 基本用法
// @description: 展示操作结果页面。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntResultPage(
    status: AntResultPageStatus.success,
    title: '提交成功',
    description: <Widget>[Text('我们已收到你的反馈。')],
  );
}
