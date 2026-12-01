// @demo: status
// @title: 状态
// @description: 展示过期与刷新状态。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const Row(
    children: <Widget>[
      AntQRCode(
        value: 'https://ant.design',
        size: 140,
        status: AntQRCodeStatus.expired,
      ),
      SizedBox(width: 16),
      AntQRCode(value: 'https://ant.design', size: 140),
    ],
  );
}
