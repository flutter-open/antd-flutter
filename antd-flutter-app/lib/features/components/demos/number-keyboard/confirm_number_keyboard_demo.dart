// @demo: confirm
// @title: 自定义确认
// @description: 自定义确认按钮文案与最大长度。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntNumberKeyboard(
    title: '输入验证码',
    maxLength: 4,
    confirmText: '完成',
  );
}
