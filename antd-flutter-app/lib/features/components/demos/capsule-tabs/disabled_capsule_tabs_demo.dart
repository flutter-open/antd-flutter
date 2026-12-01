// @demo: disabled
// @title: 禁用选项
// @description: 通过 disabledOf 禁用指定标签。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntCapsuleTabs<String>(
    items: const <String>['全部', '进行中', '已完成'],
    defaultActiveKey: '全部',
    disabledOf: (item) => item == '已完成',
    childBuilder: (_, String item, int index) =>
        Padding(padding: const EdgeInsets.all(16), child: Text('$item 内容')),
  );
}
