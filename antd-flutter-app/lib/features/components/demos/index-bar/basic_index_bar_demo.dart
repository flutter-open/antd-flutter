// @demo: basic
// @title: 基本用法
// @description: 按字母索引快速定位分组。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  const items = <String>['A', 'B', 'C', 'D'];
  return SizedBox(
    height: 220,
    child: AntIndexBar<String>(
      items: items,
      titleBuilder: (context, item, index) => Text(item),
      childBuilder: (context, item) => Padding(
        padding: const EdgeInsets.all(12),
        child: Text('分组 $item 的内容'),
      ),
    ),
  );
}
