// @demo: text
// @title: 带文字
// @description: 通过 checkedChildren 与 unCheckedChildren 显示文案。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TextSwitchDemo extends StatelessWidget {
  const TextSwitchDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntSwitch(
      defaultChecked: true,
      checkedChildren: Text('开'),
      unCheckedChildren: Text('关'),
    );
  }
}

Widget buildDemo(BuildContext context) => const TextSwitchDemo();
