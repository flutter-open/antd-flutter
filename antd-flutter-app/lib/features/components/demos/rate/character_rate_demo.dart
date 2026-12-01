// @demo: character
// @title: 自定义字符
// @description: 通过 character 替换星星图标。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntRate(defaultValue: 2, character: AntIcons.heartOutlined);
}
