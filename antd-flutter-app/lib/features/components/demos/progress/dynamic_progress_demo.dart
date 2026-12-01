// @demo: dynamic
// @title: 动态进度
// @description: 结合按钮控制进度变化。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DynamicProgressDemo extends StatefulWidget {
  const DynamicProgressDemo({super.key});

  @override
  State<DynamicProgressDemo> createState() => _DynamicProgressDemoState();
}

class _DynamicProgressDemoState extends State<DynamicProgressDemo> {
  double _percent = 40;

  void _change(double delta) {
    setState(() => _percent = (_percent + delta).clamp(0, 100));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntProgress(percent: _percent),
        const SizedBox(height: 16),
        AntSpace(
          children: <Widget>[
            AntButton(
              size: AntButtonSize.small,
              onTap: () => _change(-10),
              child: const Text('-10'),
            ),
            AntButton(
              size: AntButtonSize.small,
              onTap: () => _change(10),
              child: const Text('+10'),
            ),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const DynamicProgressDemo();
