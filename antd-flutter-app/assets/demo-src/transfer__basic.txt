// @demo: basic
// @title: 基本用法
// @description: 在两个列表之间移动条目。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 240,
    child: AntTransfer<String>(
      dataSource: const <String>['张三', '李四', '王五', '赵六'],
      keyOf: (item) => item,
      titleBuilder: (context, String item) => Text(item),
    ),
  );
}
