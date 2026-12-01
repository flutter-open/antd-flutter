// @demo: basic
// @title: 基本用法
// @description: 点击查看大图并支持缩放。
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
          child: const Text('查看大图'),
        ),
        if (_open)
          AntImageViewer(
            images: const <String>[
              'https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg',
            ],
            open: true,
            onClose: () => setState(() => _open = false),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const _Demo();
