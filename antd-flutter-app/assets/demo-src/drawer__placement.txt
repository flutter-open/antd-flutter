// @demo: placement
// @title: 位置
// @description: 通过 placement 设置抽屉滑出方向。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PlacementDrawerDemo extends StatefulWidget {
  const PlacementDrawerDemo({super.key});

  @override
  State<PlacementDrawerDemo> createState() => _PlacementDrawerDemoState();
}

class _PlacementDrawerDemoState extends State<PlacementDrawerDemo> {
  AntDrawerPlacement _placement = AntDrawerPlacement.left;
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: 8,
          children: <Widget>[
            AntButton(
              onTap: () => setState(() {
                _placement = AntDrawerPlacement.left;
                _open = true;
              }),
              child: const Text('左侧'),
            ),
            AntButton(
              onTap: () => setState(() {
                _placement = AntDrawerPlacement.top;
                _open = true;
              }),
              child: const Text('顶部'),
            ),
          ],
        ),
        AntDrawer(
          open: _open,
          placement: _placement,
          title: const Text('抽屉'),
          onClose: () => setState(() => _open = false),
          child: const Text('从不同方向滑出的抽屉。'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const PlacementDrawerDemo();
