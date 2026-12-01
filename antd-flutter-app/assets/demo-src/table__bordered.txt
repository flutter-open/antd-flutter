// @demo: bordered
// @title: 带边框
// @description: 设置 bordered 展示边框与斑马纹。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntTable<({String key, String value})>(
    bordered: true,
    size: AntTableSize.small,
    rowKey: (row) => row.key,
    columns: <AntTableColumn<({String key, String value})>>[
      AntTableColumn<({String key, String value})>(
        title: '字段',
        cell: (_, row, _) => Text(row.key),
      ),
      AntTableColumn<({String key, String value})>(
        title: '值',
        cell: (_, row, _) => Text(row.value),
      ),
    ],
    dataSource: const <({String key, String value})>[
      (key: '主题', value: 'Ant Design'),
      (key: '组件', value: 'Table'),
      (key: '尺寸', value: 'small'),
    ],
  );
}
