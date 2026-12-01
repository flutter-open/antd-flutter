// @demo: basic
// @title: 基本用法
// @description: 加载网络图片并支持点击预览。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntImage(
    src: 'https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg',
    width: 160,
    height: 160,
    fit: BoxFit.contain,
  );
}
