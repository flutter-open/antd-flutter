// @demo: basic
// @title: 基本用法
// @description: 点击按钮打开对话框。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicModalDemo extends StatefulWidget {
  const BasicModalDemo({super.key});

  @override
  State<BasicModalDemo> createState() => _BasicModalDemoState();
}

class _BasicModalDemoState extends State<BasicModalDemo> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () => setState(() => _open = true),
          child: const Text('打开对话框'),
        ),
        AntModal(
          open: _open,
          title: '对话框标题',
          content: const Text('这里是对话框的内容，可以承载说明或表单。'),
          onOk: () => setState(() => _open = false),
          onCancel: () => setState(() => _open = false),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicModalDemo();
