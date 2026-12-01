// @demo: basic
// @title: 基本用法
// @description: 胶囊风格的标签页。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntCapsuleTabs<String>(
    items: const <String>['推荐', '关注', '热榜'],
    defaultActiveKey: '推荐',
    childBuilder: (_, String item, int index) =>
        Padding(padding: const EdgeInsets.all(16), child: Text('$item 内容')),
  );
}
