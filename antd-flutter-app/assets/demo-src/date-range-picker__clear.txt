// @demo: clear
// @title: 可清除
// @description: 开启 allowClear 清除已选区间。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntDateRangePicker(
    allowClear: true,
    placeholderStart: '开始日期',
    placeholderEnd: '结束日期',
  );
}
