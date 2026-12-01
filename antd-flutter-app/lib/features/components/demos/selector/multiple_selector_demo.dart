// @demo: multiple
// @title: 多选
// @description: 设置 multiple 支持多选。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntSelector<String>(
    multiple: true,
    options: const <String>['北京', '上海', '广州', '深圳'],
    defaultValue: const <String>['上海'],
    columns: 2,
  );
}
