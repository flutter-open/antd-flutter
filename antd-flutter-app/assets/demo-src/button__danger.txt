// @demo: danger
// @title: 危险按钮
// @description: 在 4.0 之后，危险成为一种按钮属性而不是按钮类型。
// @order: 110
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DangerButtonDemo extends StatelessWidget {
  const DangerButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          danger: true,
          onTap: () {},
          child: const Text('Primary'),
        ),
        AntButton(
          danger: true,
          onTap: () {},
          child: const Text('Default'),
        ),
        AntButton(
          type: AntButtonType.dashed,
          danger: true,
          onTap: () {},
          child: const Text('Dashed'),
        ),
        AntButton(
          type: AntButtonType.text,
          danger: true,
          onTap: () {},
          child: const Text('Text'),
        ),
        AntButton(
          type: AntButtonType.link,
          danger: true,
          onTap: () {},
          child: const Text('Link'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const DangerButtonDemo();
