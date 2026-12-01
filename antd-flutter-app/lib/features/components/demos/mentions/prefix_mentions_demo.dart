// @demo: prefix
// @title: 自定义前缀
// @description: 通过 prefix 修改触发字符。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntMentions<String>(
    prefix: '#',
    placeholder: '输入 # 选择标签',
    options: <String>['设计', '研发', '运营'],
  );
}
