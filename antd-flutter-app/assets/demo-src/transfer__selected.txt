// @demo: selected
// @title: 默认选中
// @description: 通过 defaultTargetKeys 指定右侧初始条目。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 240,
    child: AntTransfer<String>(
      dataSource: const <String>['设计', '研发', '测试', '运营'],
      keyOf: (item) => item,
      defaultTargetKeys: const <Object>['研发'],
      titleBuilder: (context, String item) => Text(item),
    ),
  );
}
