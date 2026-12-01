// @demo: color
// @title: 颜色
// @description: 通过 colorOf 设置节点颜色。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Event {
  const _Event(this.content, this.color);
  final String content;
  final AntTimelineColor color;
}

const List<_Event> _events = <_Event>[
  _Event('完成创建', AntTimelineColor.green),
  _Event('进行中的任务', AntTimelineColor.blue),
  _Event('任务失败', AntTimelineColor.red),
  _Event('普通节点', AntTimelineColor.gray),
];

class ColorTimelineDemo extends StatelessWidget {
  const ColorTimelineDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntTimeline<_Event>(
      items: _events,
      contentBuilder: (_, _Event item, _) => Text(item.content),
      colorOf: (_Event item) => item.color,
    );
  }
}

Widget buildDemo(BuildContext context) => const ColorTimelineDemo();
