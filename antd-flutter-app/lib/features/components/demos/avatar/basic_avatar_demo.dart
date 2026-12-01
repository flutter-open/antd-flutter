// @demo: basic
// @title: 基本用法
// @description: 支持文字、图标与图片三种内容形式。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicAvatarDemo extends StatelessWidget {
  const BasicAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntFlex(
      wrap: true,
      gap: AntFlexGap.all(16),
      children: <Widget>[
        AntAvatar(child: 'U'),
        AntAvatar(icon: AntdIcon(AntIcons.userOutlined)),
        AntAvatar(child: '张三'),
        AntAvatar(icon: AntdIcon(AntIcons.teamOutlined)),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicAvatarDemo();
