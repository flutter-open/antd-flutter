// @demo: trigger
// @title: 触发方式
// @description: 设置 trigger 为 click 点击触发气泡。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TriggerPopoverDemo extends StatelessWidget {
  const TriggerPopoverDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPopover(
      trigger: AntPopoverTrigger.click,
      content: SizedBox(
        width: 180,
        child: Text('点击触发的气泡内容。'),
      ),
      child: AntButton(child: Text('点击查看')),
    );
  }
}

Widget buildDemo(BuildContext context) => const TriggerPopoverDemo();
