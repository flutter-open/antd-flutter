// @demo: position
// @title: 弹出位置
// @description: 控制弹出层出现方向。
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
          child: const Text('顶部弹出'),
        ),
        if (_open)
          AntPopup(
            visible: true,
            position: AntPopupPosition.top,
            body: const Padding(
              padding: EdgeInsets.all(24),
              child: Text('顶部弹出内容'),
            ),
            onClose: () => setState(() => _open = false),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const _Demo();
