// @demo: ghost
// @title: 幽灵按钮
// @description: 幽灵按钮将按钮的内容反色，背景变为透明，常用在有色背景上。
// @order: 70
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GhostButtonDemo extends StatelessWidget {
  const GhostButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AntTheme.of(context).colorFill,
        borderRadius: BorderRadius.circular(
          AntTheme.of(context).borderRadiusLG,
        ),
      ),
      child: AntFlex(
        gap: const AntFlexGap.all(8),
        wrap: true,
        children: <Widget>[
          AntButton(
            type: AntButtonType.primary,
            ghost: true,
            onTap: () {},
            child: const Text('Primary'),
          ),
          AntButton(ghost: true, onTap: () {}, child: const Text('Default')),
          AntButton(
            type: AntButtonType.dashed,
            ghost: true,
            onTap: () {},
            child: const Text('Dashed'),
          ),
          AntButton(
            danger: true,
            ghost: true,
            onTap: () {},
            child: const Text('Danger'),
          ),
        ],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const GhostButtonDemo();
