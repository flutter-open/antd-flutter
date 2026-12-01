// @demo: size
// @title: 按钮尺寸
// @description: 按钮有大、中、小三种尺寸。通过设置 size 为 large、small 分别把按钮设为大、小尺寸。若不设置 size，则尺寸默认为 middle。
// @order: 50
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SizeButtonDemo extends StatelessWidget {
  const SizeButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntFlex(
          gap: const AntFlexGap.all(8),
          wrap: true,
          children: <Widget>[
            AntButton(
              type: AntButtonType.primary,
              size: AntButtonSize.large,
              onTap: () {},
              child: const Text('Large'),
            ),
            AntButton(
              type: AntButtonType.primary,
              size: AntButtonSize.middle,
              onTap: () {},
              child: const Text('Medium'),
            ),
            AntButton(
              type: AntButtonType.primary,
              size: AntButtonSize.small,
              onTap: () {},
              child: const Text('Small'),
            ),
          ],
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
              size: AntButtonSize.large,
              onTap: () {},
              child: const Text('Primary'),
            ),
            AntButton(
              size: AntButtonSize.large,
              onTap: () {},
              child: const Text('Default'),
            ),
            AntButton(
              type: AntButtonType.dashed,
              size: AntButtonSize.large,
              onTap: () {},
              child: const Text('Dashed'),
            ),
            AntButton(
              type: AntButtonType.link,
              size: AntButtonSize.large,
              onTap: () {},
              child: const Text('Link'),
            ),
            AntButton(
              type: AntButtonType.primary,
              size: AntButtonSize.large,
              icon: const AntdIcon(AntIcons.downloadOutlined),
              onTap: () {},
            ),
            AntButton(
              type: AntButtonType.primary,
              size: AntButtonSize.large,
              icon: const AntdIcon(AntIcons.downloadOutlined),
              onTap: () {},
              child: const Text('Download'),
            ),
            AntButton(
              size: AntButtonSize.large,
              icon: const AntdIcon(AntIcons.downloadOutlined),
              onTap: () {},
            ),
            AntButton(
              size: AntButtonSize.large,
              icon: const AntdIcon(AntIcons.downloadOutlined),
              onTap: () {},
              child: const Text('Download'),
            ),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SizeButtonDemo();
