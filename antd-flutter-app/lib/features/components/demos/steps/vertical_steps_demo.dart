// @demo: vertical
// @title: 垂直方向
// @description: 设置 direction 为 vertical 垂直展示步骤。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class VerticalStepsDemo extends StatelessWidget {
  const VerticalStepsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSteps<String>(
      direction: AntStepsDirection.vertical,
      current: 1,
      items: const <String>['填写信息', '确认信息', '完成'],
      titleBuilder: (_, String item, _) => Text(item),
      descriptionBuilder: (_, String item, _) => Text('这里是「$item」的说明'),
    );
  }
}

Widget buildDemo(BuildContext context) => const VerticalStepsDemo();
