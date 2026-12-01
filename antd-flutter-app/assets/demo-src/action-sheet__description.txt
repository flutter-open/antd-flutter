// @demo: description
// @title: 带描述
// @description: 为操作项添加说明文字。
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
          child: const Text('选择操作'),
        ),
        if (_open)
          AntActionSheet(
            visible: true,
            extraDescription: '请选择要执行的操作',
            actions: <ActionSheetAction>[
              ActionSheetAction(
                text: '保存草稿',
                description: '稍后继续编辑',
                onClick: (ActionSheetAction action) {},
              ),
              ActionSheetAction(
                text: '发布',
                description: '立即发布给所有人',
                onClick: (ActionSheetAction action) {},
              ),
            ],
            onClose: () => setState(() => _open = false),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const _Demo();
