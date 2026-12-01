// @demo: basic
// @title: 基本用法
// @description: 从右侧滑出抽屉展示内容。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicDrawerDemo extends StatefulWidget {
  const BasicDrawerDemo({super.key});

  @override
  State<BasicDrawerDemo> createState() => _BasicDrawerDemoState();
}

class _BasicDrawerDemoState extends State<BasicDrawerDemo> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () => setState(() => _open = true),
          child: const Text('打开抽屉'),
        ),
        AntDrawer(
          open: _open,
          title: const Text('抽屉标题'),
          onClose: () => setState(() => _open = false),
          child: const Text('这里是抽屉的内容区域。'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicDrawerDemo();
