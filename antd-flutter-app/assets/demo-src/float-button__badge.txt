// @demo: badge
// @title: 带角标
// @description: 通过 badge 展示未读数量，tooltip 提供提示。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      AntFloatButton(
        icon: const AntdIcon(AntIcons.bellOutlined),
        badge: const AntFloatButtonBadge(count: 12),
        tooltip: '通知',
        onClick: () {},
      ),
      const SizedBox(width: 16),
      AntFloatButton(
        icon: const AntdIcon(AntIcons.commentOutlined),
        badge: const AntFloatButtonBadge(dot: true),
        onClick: () {},
      ),
    ],
  );
}
