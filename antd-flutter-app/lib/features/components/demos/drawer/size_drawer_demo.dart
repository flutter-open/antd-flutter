// @demo: size
// @title: 自定义尺寸
// @description: 通过 width 设置抽屉宽度。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SizeDrawerDemo extends StatefulWidget {
  const SizeDrawerDemo({super.key});

  @override
  State<SizeDrawerDemo> createState() => _SizeDrawerDemoState();
}

class _SizeDrawerDemoState extends State<SizeDrawerDemo> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AntButton(
          onTap: () => setState(() => _open = true),
          child: const Text('宽抽屉'),
        ),
        AntDrawer(
          open: _open,
          width: 520,
          title: const Text('宽抽屉'),
          onClose: () => setState(() => _open = false),
          child: const Text('宽度为 520 的抽屉内容。'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SizeDrawerDemo();
