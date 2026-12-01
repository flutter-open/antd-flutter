// @demo: pagination
// @title: 分页
// @description: 通过 pagination 开启分页。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final rows = List<({String id, String task, String status})>.generate(
    8,
    (index) => (
      id: '${index + 1}',
      task: '任务 ${index + 1}',
      status: index.isEven ? '进行中' : '已完成',
    ),
  );
  return AntTable<({String id, String task, String status})>(
    rowKey: (row) => row.id,
    pagination: true,
    pageSize: 5,
    columns: <AntTableColumn<({String id, String task, String status})>>[
      AntTableColumn<({String id, String task, String status})>(
        title: '编号',
        width: 70,
        cell: (_, row, _) => Text(row.id),
      ),
      AntTableColumn<({String id, String task, String status})>(
        title: '任务',
        cell: (_, row, _) => Text(row.task),
      ),
      AntTableColumn<({String id, String task, String status})>(
        title: '状态',
        cell: (_, row, _) => AntTag(
          color: row.status == '已完成'
              ? AntTagColor.success
              : AntTagColor.processing,
          child: row.status,
        ),
      ),
    ],
    dataSource: rows,
  );
}
