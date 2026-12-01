// @demo: basic
// @title: 基本用法
// @description: 左滑显示操作按钮。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return Column(
    children: <Widget>[
      AntSwipeAction(
        rightActions: <AntSwipeActionItem>[
          AntSwipeActionItem(text: '编辑', onPressed: () {}),
          AntSwipeActionItem(
            text: '删除',
            color: theme.colorError,
            onPressed: () {},
          ),
        ],
        child: const AntListItem(
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('左滑这一行'),
              SizedBox(height: 4),
              Text('查看操作按钮', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    ],
  );
}
