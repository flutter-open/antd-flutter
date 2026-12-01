// @demo: shape
// @title: 形状
// @description: 支持圆形与方形两种头像形状。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ShapeAvatarDemo extends StatelessWidget {
  const ShapeAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntFlex(
      wrap: true,
      gap: AntFlexGap.all(16),
      children: <Widget>[
        AntAvatar(shape: AntAvatarShape.circle, child: '圆'),
        AntAvatar(shape: AntAvatarShape.square, child: '方'),
        AntAvatar(
          shape: AntAvatarShape.square,
          icon: AntdIcon(AntIcons.userOutlined),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const ShapeAvatarDemo();
