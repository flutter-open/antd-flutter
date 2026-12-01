// @demo: fullscreen
// @title: 全屏日历
// @description: 全屏展示日历。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(height: 360, child: AntCalendar(fullscreen: true));
}
