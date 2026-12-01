// @demo: basic
// @title: 基本用法
// @description: 点击按钮打开确认对话框。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Demo extends StatefulWidget {
  const _Demo();
  @override
  State<_Demo> createState() => _DemoState();
}

class _DemoState extends State<_Demo> {
  bool _open = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () => setState(() => _open = true),
          child: const Text('打开对话框'),
        ),
        if (_open)
          AntDialog(
            visible: true,
            title: '对话框标题',
            content: const Text('这里是对话框内容。'),
            onClick: () => setState(() => _open = false),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const _Demo();
