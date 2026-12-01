// @demo: basic
// @title: 基本用法
// @description: 简单的徽标展示，可附着在图标、头像或文字上。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicBadgeDemo extends StatelessWidget {
  const BasicBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      wrap: true,
      gap: const AntFlexGap.all(24),
      children: <Widget>[
        const AntBadge(
          count: 5,
          child: AntdIcon(AntIcons.bellOutlined, size: 24),
        ),
        const AntBadge(
          count: 0,
          showZero: true,
          child: AntdIcon(AntIcons.mailOutlined, size: 24),
        ),
        const AntBadge(
          count: 109,
          child: AntdIcon(AntIcons.commentOutlined, size: 24),
        ),
        AntBadge(
          dot: true,
          child: AntdIcon(AntIcons.notificationOutlined, size: 24),
        ),
        const AntBadge(count: 12, child: AntAvatar(child: 'A')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicBadgeDemo();
