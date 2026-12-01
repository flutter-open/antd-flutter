// @demo: basic
// @title: 基本用法
// @description: 底部弹出操作菜单。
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
          onTap: () => setState(() => _open = true),
          child: const Text('打开操作菜单'),
        ),
        if (_open)
          AntActionSheet(
            visible: true,
            cancelText: '取消',
            actions: <ActionSheetAction>[
              ActionSheetAction(
                text: '编辑',
                onClick: (ActionSheetAction action) {},
              ),
              ActionSheetAction(
                text: '分享',
                onClick: (ActionSheetAction action) {},
              ),
              ActionSheetAction(
                text: '删除',
                danger: true,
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
