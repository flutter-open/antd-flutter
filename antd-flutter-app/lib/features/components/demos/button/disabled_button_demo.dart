// @demo: disabled
// @title: 不可用状态
// @description: 添加 disabled 属性即可让按钮处于不可用状态，同时按钮样式也会改变。
// @order: 90
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DisabledButtonDemo extends StatelessWidget {
  const DisabledButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () {},
          child: const Text('Primary'),
        ),
        const AntButton(
          type: AntButtonType.primary,
          disabled: true,
          child: Text('Primary(disabled)'),
        ),
        AntButton(onTap: () {}, child: const Text('Default')),
        const AntButton(disabled: true, child: Text('Default(disabled)')),
        AntButton(
          type: AntButtonType.dashed,
          onTap: () {},
          child: const Text('Dashed'),
        ),
        const AntButton(
          type: AntButtonType.dashed,
          disabled: true,
          child: Text('Dashed(disabled)'),
        ),
        AntButton(
          type: AntButtonType.text,
          onTap: () {},
          child: const Text('Text'),
        ),
        const AntButton(
          type: AntButtonType.text,
          disabled: true,
          child: Text('Text(disabled)'),
        ),
        AntButton(
          type: AntButtonType.link,
          onTap: () {},
          child: const Text('Link'),
        ),
        const AntButton(
          type: AntButtonType.link,
          disabled: true,
          child: Text('Link(disabled)'),
        ),
        AntButton(
          type: AntButtonType.primary,
          danger: true,
          onTap: () {},
          child: const Text('Danger Primary'),
        ),
        const AntButton(
          type: AntButtonType.primary,
          danger: true,
          disabled: true,
          child: Text('Danger Primary(disabled)'),
        ),
        AntButton(
          danger: true,
          onTap: () {},
          child: const Text('Danger Default'),
        ),
        const AntButton(
          danger: true,
          disabled: true,
          child: Text('Danger Default(disabled)'),
        ),
        AntButton(
          type: AntButtonType.dashed,
          danger: true,
          onTap: () {},
          child: const Text('Danger Dashed'),
        ),
        const AntButton(
          type: AntButtonType.dashed,
          danger: true,
          disabled: true,
          child: Text('Danger Dashed(disabled)'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const DisabledButtonDemo();
