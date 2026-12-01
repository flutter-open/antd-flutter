// @demo: basic
// @title: 基本用法
// @description: 以多列布局展示键值对信息。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicDescriptionsDemo extends StatelessWidget {
  const BasicDescriptionsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    const items = <MapEntry<String, String>>[
      MapEntry('用户名', '张三'),
      MapEntry('手机号', '138****8888'),
      MapEntry('邮箱', 'zhangsan@example.com'),
      MapEntry('部门', '设计研发部'),
      MapEntry('职位', '产品设计师'),
      MapEntry('状态', '在职'),
    ];
    return AntDescriptions<MapEntry<String, String>>(
      title: const Text('用户信息'),
      items: items,
      column: 1,
      labelBuilder: (
        BuildContext context,
        MapEntry<String, String> item,
        int index,
      ) => Text(item.key),
      contentBuilder: (
        BuildContext context,
        MapEntry<String, String> item,
        int index,
      ) => Text(item.value),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicDescriptionsDemo();
