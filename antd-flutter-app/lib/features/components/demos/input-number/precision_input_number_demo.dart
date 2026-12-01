// @demo: precision
// @title: 精度与步长
// @description: 设置 step 与 precision 控制小数位。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: 200,
    child: AntInputNumber(defaultValue: 1.5, step: 0.1, precision: 1),
  );
}
