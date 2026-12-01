// @demo: two-tone
// @title: 双色图标
// @description: 使用 AntIconsTwotone 渲染双色 SVG 图标，可通过 twoToneColor 调整主色。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TwoToneIconDemo extends StatelessWidget {
  const TwoToneIconDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntFlex(
      gap: const AntFlexGap.all(24),
      wrap: true,
      children: <Widget>[
        AntdIcon(AntIconsTwotone.checkCircleTwoTone, size: 28),
        AntdIcon(
          AntIconsTwotone.heartTwoTone,
          size: 28,
          twoToneColor: theme.colorError,
        ),
        AntdIcon(
          AntIconsTwotone.starTwoTone,
          size: 28,
          twoToneColor: theme.colorWarning,
        ),
        AntdIcon(
          AntIconsTwotone.smileTwoTone,
          size: 28,
          twoToneColor: theme.colorPrimary,
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const TwoToneIconDemo();
