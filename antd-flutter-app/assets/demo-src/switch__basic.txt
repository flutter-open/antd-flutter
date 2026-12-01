// @demo: basic
// @title: 基本用法
// @description: 基础开关。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicSwitchDemo extends StatelessWidget {
  const BasicSwitchDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntSwitch(defaultChecked: true),
        SizedBox(height: 12),
        AntSwitch(),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicSwitchDemo();
