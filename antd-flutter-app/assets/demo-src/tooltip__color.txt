// @demo: color
// @title: 自定义颜色
// @description: 通过 color 设置提示背景色。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ColorTooltipDemo extends StatelessWidget {
  const ColorTooltipDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    return AntTooltip(
      color: theme.colorSuccess,
      tooltip: const Text('操作成功'),
      child: const AntButton(child: Text('成功提示')),
    );
  }
}

Widget buildDemo(BuildContext context) => const ColorTooltipDemo();
