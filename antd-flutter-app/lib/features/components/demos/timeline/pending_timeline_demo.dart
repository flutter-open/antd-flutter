// @demo: pending
// @title: 待办节点
// @description: 设置 pending 在末尾增加待办节点。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PendingTimelineDemo extends StatelessWidget {
  const PendingTimelineDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntTimeline<String>(
      items: <String>['提交需求', '开发完成', '等待验收'],
      contentBuilder: _content,
      pending: true,
      pendingContent: Text('进行中'),
    );
  }

  static Widget _content(BuildContext context, String item, int index) =>
      Text(item);
}

Widget buildDemo(BuildContext context) => const PendingTimelineDemo();
