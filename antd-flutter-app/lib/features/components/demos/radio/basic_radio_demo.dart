// @demo: basic
// @title: 基本用法
// @description: 基础单选框。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicRadioDemo extends StatelessWidget {
  const BasicRadioDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntRadio(defaultChecked: true, child: Text('选项一')),
        SizedBox(height: 12),
        AntRadio(child: Text('选项二')),
        SizedBox(height: 12),
        AntRadio(disabled: true, child: Text('禁用选项')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicRadioDemo();
