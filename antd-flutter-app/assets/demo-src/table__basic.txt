// @demo: basic
// @title: 基本用法
// @description: 简单的表格展示。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _User {
  const _User(this.name, this.age, this.city);
  final String name;
  final int age;
  final String city;
}

Widget buildDemo(BuildContext context) {
  const users = <_User>[
    _User('张三', 28, '北京'),
    _User('李四', 32, '上海'),
    _User('王五', 25, '广州'),
  ];
  return AntTable<_User>(
    rowKey: (user) => user.name,
    columns: <AntTableColumn<_User>>[
      AntTableColumn<_User>(
        title: '姓名',
        cell: (_, _User user, _) => Text(user.name),
      ),
      AntTableColumn<_User>(
        title: '年龄',
        width: 80,
        cell: (_, _User user, _) => Text('${user.age}'),
      ),
      AntTableColumn<_User>(
        title: '城市',
        cell: (_, _User user, _) => Text(user.city),
      ),
    ],
    dataSource: users,
  );
}
