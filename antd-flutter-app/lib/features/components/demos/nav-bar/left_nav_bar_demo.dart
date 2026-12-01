// @demo: left
// @title: 左右自定义
// @description: 通过 left 与 right 自定义两侧内容。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntNavBar(
    back: false,
    left: const AntButton(type: AntButtonType.text, child: Text('取消')),
    right: const AntButton(type: AntButtonType.primary, child: Text('保存')),
    child: const Text('编辑资料'),
  );
}
