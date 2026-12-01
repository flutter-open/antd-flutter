// @demo: basic
// @title: 基本用法
// @description: 设置 current 展示当前所处的步骤。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicStepsDemo extends StatelessWidget {
  const BasicStepsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntSteps<String>(
        current: 1,
        items: const <String>['填写', '确认', '完成'],
        titleBuilder: (_, String item, _) => Text(item),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicStepsDemo();
