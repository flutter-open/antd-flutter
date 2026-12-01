// @demo: basic
// @title: 基本用法
// @description: 四种语义类型的提示，可通过 showIcon 显示图标。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicAlertDemo extends StatelessWidget {
  const BasicAlertDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntAlert(message: '信息提示', showIcon: true),
        SizedBox(height: 12),
        AntAlert(type: AntAlertType.success, message: '成功提示', showIcon: true),
        SizedBox(height: 12),
        AntAlert(type: AntAlertType.warning, message: '警告提示', showIcon: true),
        SizedBox(height: 12),
        AntAlert(type: AntAlertType.error, message: '错误提示', showIcon: true),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicAlertDemo();
