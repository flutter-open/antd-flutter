// @demo: placement
// @title: 位置
// @description: 通过 placement 设置提示出现的位置。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PlacementTooltipDemo extends StatelessWidget {
  const PlacementTooltipDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 8,
      runSpacing: 8,
      children: <Widget>[
        AntTooltip(
          placement: AntTooltipPlacement.top,
          tooltip: Text('上方提示'),
          child: AntButton(child: Text('上')),
        ),
        AntTooltip(
          placement: AntTooltipPlacement.bottom,
          tooltip: Text('下方提示'),
          child: AntButton(child: Text('下')),
        ),
        AntTooltip(
          placement: AntTooltipPlacement.left,
          tooltip: Text('左侧提示'),
          child: AntButton(child: Text('左')),
        ),
        AntTooltip(
          placement: AntTooltipPlacement.right,
          tooltip: Text('右侧提示'),
          child: AntButton(child: Text('右')),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const PlacementTooltipDemo();
