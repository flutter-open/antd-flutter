// @demo: disabled
// @title: 禁用与状态
// @description: 支持禁用与错误状态。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: 200,
    child: Column(
      children: <Widget>[
        AntInputNumber(defaultValue: 2, disabled: true),
        SizedBox(height: 12),
        AntInputNumber(defaultValue: 5, status: AntInputStatus.error),
      ],
    ),
  );
}
