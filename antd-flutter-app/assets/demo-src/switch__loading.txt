// @demo: loading
// @title: 加载与禁用
// @description: 加载中与禁用状态不可切换。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingSwitchDemo extends StatelessWidget {
  const LoadingSwitchDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntSwitch(defaultChecked: true, loading: true),
        SizedBox(height: 12),
        AntSwitch(disabled: true),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingSwitchDemo();
