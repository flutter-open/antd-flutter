// @demo: icon
// @title: 按钮图标
// @description: 可以通过 icon 属性添加图标。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class IconButtonDemo extends StatelessWidget {
  const IconButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          shape: AntButtonShape.circle,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
        ),
        AntButton(
          type: AntButtonType.primary,
          shape: AntButtonShape.circle,
          onTap: () {},
          child: const Text('A'),
        ),
        AntButton(
          type: AntButtonType.primary,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
          child: const Text('Search'),
        ),
        AntButton(
          shape: AntButtonShape.circle,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
        ),
        AntButton(
          shape: AntButtonShape.round,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
          child: const Text('Search'),
        ),
        AntButton(
          type: AntButtonType.dashed,
          shape: AntButtonShape.circle,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
        ),
        AntButton(
          type: AntButtonType.dashed,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
          child: const Text('Search'),
        ),
        AntButton(
          type: AntButtonType.text,
          shape: AntButtonShape.circle,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const IconButtonDemo();
