// @demo: basic
// @title: 基本用法
// @description: 鼠标移入显示文字提示。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicTooltipDemo extends StatelessWidget {
  const BasicTooltipDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntTooltip(
      tooltip: Text('这是一段提示文字'),
      child: AntButton(child: Text('悬浮提示')),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicTooltipDemo();
