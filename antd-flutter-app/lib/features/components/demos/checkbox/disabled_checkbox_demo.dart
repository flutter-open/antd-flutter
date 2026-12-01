// @demo: disabled
// @title: 禁用
// @description: 禁用状态不可交互。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DisabledCheckboxDemo extends StatelessWidget {
  const DisabledCheckboxDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntCheckbox(disabled: true, child: Text('未选中禁用')),
        SizedBox(height: 12),
        AntCheckbox(disabled: true, defaultChecked: true, child: Text('已选中禁用')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const DisabledCheckboxDemo();
