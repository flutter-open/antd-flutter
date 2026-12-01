// @demo: basic
// @title: 基本用法
// @description: 鼠标悬浮或点击显示气泡卡片。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicPopoverDemo extends StatelessWidget {
  const BasicPopoverDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPopover(
      content: SizedBox(
        width: 200,
        child: Text('这是一段气泡卡片的内容，可以承载说明或操作。'),
      ),
      child: AntButton(child: Text('悬浮查看')),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicPopoverDemo();
