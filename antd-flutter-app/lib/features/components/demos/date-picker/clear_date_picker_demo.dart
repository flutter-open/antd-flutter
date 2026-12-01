// @demo: clear
// @title: 可清除
// @description: 开启 allowClear 清除已选日期。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: 240,
    child: AntDatePicker(
      defaultValue: null,
      placeholder: '请选择日期',
      allowClear: true,
    ),
  );
}
