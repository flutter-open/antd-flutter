// @demo: basic
// @title: 基本用法
// @description: 基础复选框与半选状态。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicCheckboxDemo extends StatelessWidget {
  const BasicCheckboxDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntCheckbox(child: Text('同意协议')),
        SizedBox(height: 12),
        AntCheckbox(defaultChecked: true, child: Text('已选中')),
        SizedBox(height: 12),
        AntCheckbox(indeterminate: true, child: Text('半选状态')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicCheckboxDemo();
