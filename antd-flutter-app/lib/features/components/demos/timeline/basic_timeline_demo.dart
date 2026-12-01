// @demo: basic
// @title: 基本用法
// @description: 基础时间轴，展示事件与时间。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Event {
  const _Event(this.time, this.content);
  final String time;
  final String content;
}

const List<_Event> _events = <_Event>[
  _Event('2026-12-02 09:00', '创建项目'),
  _Event('2026-12-02 10:30', '完成组件开发'),
  _Event('2026-12-02 14:00', '发布新版本'),
];

class BasicTimelineDemo extends StatelessWidget {
  const BasicTimelineDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntTimeline<_Event>(
      items: _events,
      labelBuilder: (_, _Event item, _) => Text(item.time),
      contentBuilder: (_, _Event item, _) => Text(item.content),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicTimelineDemo();
