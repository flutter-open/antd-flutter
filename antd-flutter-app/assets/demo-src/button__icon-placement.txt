// @demo: icon-placement
// @title: 按钮图标位置
// @description: 通过设置 iconPlacement 为 start 或 end 分别设置按钮图标的位置。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class IconPlacementButtonDemo extends StatefulWidget {
  const IconPlacementButtonDemo({super.key});

  @override
  State<IconPlacementButtonDemo> createState() =>
      _IconPlacementButtonDemoState();
}

class _IconPlacementButtonDemoState extends State<IconPlacementButtonDemo> {
  AntButtonIconPlacement _placement = AntButtonIconPlacement.start;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntSegmented<AntButtonIconPlacement>(
          size: AntSegmentedSize.small,
          options: <AntButtonIconPlacement>[
            AntButtonIconPlacement.start,
            AntButtonIconPlacement.end,
          ],
          value: _placement,
          labelOf: (AntButtonIconPlacement value) => value.name,
          onChange: (AntButtonIconPlacement value) =>
              setState(() => _placement = value),
        ),
        const SizedBox(height: 16),
        Text(
          'Preview',
          style: TextStyle(
            fontSize: 12,
            color: AntTheme.of(context).colorTextTertiary,
          ),
        ),
        const SizedBox(height: 8),
        AntFlex(
          gap: const AntFlexGap.all(8),
          wrap: true,
          children: <Widget>[
            AntButton(
              type: AntButtonType.primary,
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
            ),
            AntButton(
              type: AntButtonType.primary,
              shape: AntButtonShape.circle,
              iconPlacement: _placement,
              onTap: () {},
              child: const Text('A'),
            ),
            AntButton(
              type: AntButtonType.primary,
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
              child: const Text('Search'),
            ),
            AntButton(
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
            ),
            AntButton(
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
              child: const Text('Search'),
            ),
            AntButton(
              type: AntButtonType.dashed,
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
            ),
            AntButton(
              type: AntButtonType.dashed,
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
              child: const Text('Search'),
            ),
            AntButton(
              type: AntButtonType.primary,
              loading: true,
              iconPlacement: _placement,
              icon: const AntdIcon(AntIcons.searchOutlined),
              onTap: () {},
              child: const Text('Loading'),
            ),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const IconPlacementButtonDemo();
