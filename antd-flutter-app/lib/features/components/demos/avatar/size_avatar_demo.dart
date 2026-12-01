// @demo: size
// @title: 尺寸
// @description: 支持 large、standard、small 预设与自定义像素尺寸。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SizeAvatarDemo extends StatelessWidget {
  const SizeAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntFlex(
      wrap: true,
      gap: AntFlexGap.all(16),
      children: <Widget>[
        AntAvatar(presetSize: AntAvatarSize.large, child: 'L'),
        AntAvatar(presetSize: AntAvatarSize.standard, child: 'M'),
        AntAvatar(presetSize: AntAvatarSize.small, child: 'S'),
        AntAvatar(size: 64, child: '64'),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SizeAvatarDemo();
