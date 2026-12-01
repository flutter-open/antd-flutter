// @demo: title
// @title: 带标题
// @description: 通过 title 设置气泡卡片的标题。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TitlePopoverDemo extends StatelessWidget {
  const TitlePopoverDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPopover(
      title: Text('卡片标题'),
      content: SizedBox(
        width: 200,
        child: Text('带标题的气泡卡片内容。'),
      ),
      child: AntButton(child: Text('带标题')),
    );
  }
}

Widget buildDemo(BuildContext context) => const TitlePopoverDemo();
