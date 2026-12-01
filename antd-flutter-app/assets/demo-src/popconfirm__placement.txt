// @demo: placement
// @title: 弹出位置
// @description: 通过 placement 控制气泡方向。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntPopconfirm(
    title: '提交审核？',
    description: '提交后将通知审核人。',
    placement: AntPopconfirmPlacement.topRight,
    okText: '提交',
    cancelText: '再想想',
    onConfirm: () {},
    child: const AntButton(child: Text('提交审核')),
  );
}
