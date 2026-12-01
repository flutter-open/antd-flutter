// @demo: confirm
// @title: 确认模式
// @description: 使用确认模式展示双按钮。
// @order: 20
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
          onTap: () => setState(() => _open = true),
          child: const Text('删除数据'),
        ),
        if (_open)
          AntDialog(
            visible: true,
            mode: AntDialogMode.confirm,
            title: '确认删除？',
            content: const Text('删除后不可恢复。'),
            onClick: () => setState(() => _open = false),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const _Demo();
