// @demo: basic
// @title: 基本用法
// @description: 悬浮在页面右下角的快捷操作按钮。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      AntFloatButton(
        icon: const AntdIcon(AntIcons.plusOutlined),
        tooltip: '新建',
        onClick: () {},
      ),
      const SizedBox(width: 16),
      AntFloatButton(
        icon: const AntdIcon(AntIcons.questionCircleOutlined),
        onClick: () {},
      ),
    ],
  );
}
