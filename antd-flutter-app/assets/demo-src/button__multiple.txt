// @demo: multiple
// @title: 多个按钮组合
// @description: 按钮组合使用时，推荐使用 1 个主操作 + n 个次操作，3 个以上操作时把更多操作放到 Dropdown 中组合使用。
// @order: 100
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class MultipleButtonDemo extends StatelessWidget {
  const MultipleButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () {},
          child: const Text('primary'),
        ),
        AntButton(onTap: () {}, child: const Text('secondary')),
        AntButton(
          type: AntButtonType.text,
          icon: const AntdIcon(AntIcons.downOutlined),
          iconPlacement: AntButtonIconPlacement.end,
          onTap: () {},
          child: const Text('Actions'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const MultipleButtonDemo();
