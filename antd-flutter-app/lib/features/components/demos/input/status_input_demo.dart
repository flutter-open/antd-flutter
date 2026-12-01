// @demo: status
// @title: 状态
// @description: 支持错误、警告与禁用状态。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class StatusInputDemo extends StatelessWidget {
  const StatusInputDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AntInput(defaultValue: '错误内容', status: AntInputStatus.error),
          SizedBox(height: 12),
          AntInput(defaultValue: '警告内容', status: AntInputStatus.warning),
          SizedBox(height: 12),
          AntInput(defaultValue: '禁用内容', disabled: true),
        ],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const StatusInputDemo();
