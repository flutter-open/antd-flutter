// @demo: block
// @title: Block 按钮
// @description: block 属性将使按钮适合其父宽度。
// @order: 80
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BlockButtonDemo extends StatelessWidget {
  const BlockButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          block: true,
          onTap: () {},
          child: const Text('Primary'),
        ),
        const SizedBox(height: 8),
        AntButton(block: true, onTap: () {}, child: const Text('Default')),
        const SizedBox(height: 8),
        AntButton(
          type: AntButtonType.dashed,
          block: true,
          onTap: () {},
          child: const Text('Dashed'),
        ),
        const SizedBox(height: 8),
        const AntButton(block: true, disabled: true, child: Text('Disabled')),
        const SizedBox(height: 8),
        AntButton(
          type: AntButtonType.text,
          block: true,
          onTap: () {},
          child: const Text('Text'),
        ),
        const SizedBox(height: 8),
        AntButton(
          type: AntButtonType.link,
          block: true,
          onTap: () {},
          child: const Text('Link'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BlockButtonDemo();
