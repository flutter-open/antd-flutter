// @demo: group
// @title: 头像组
// @description: 使用 AntAvatarGroup 展示一组头像，超出数量自动折叠。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GroupAvatarDemo extends StatelessWidget {
  const GroupAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntAvatarGroup(
      maxCount: 3,
      children: <AntAvatar>[
        AntAvatar(child: 'A'),
        AntAvatar(child: 'B'),
        AntAvatar(child: 'C'),
        AntAvatar(child: 'D'),
        AntAvatar(child: 'E'),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const GroupAvatarDemo();
