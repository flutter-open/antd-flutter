// @demo: color
// @title: 自定义颜色
// @description: 通过 color 自定义徽标背景色。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ColorBadgeDemo extends StatelessWidget {
  const ColorBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntFlex(
      wrap: true,
      gap: const AntFlexGap.all(24),
      children: <Widget>[
        AntBadge(
          count: 1,
          color: theme.colorSuccess,
          child: const AntdIcon(AntIcons.checkOutlined, size: 24),
        ),
        AntBadge(
          count: 2,
          color: theme.colorWarning,
          child: const AntdIcon(AntIcons.warningOutlined, size: 24),
        ),
        AntBadge(
          count: 3,
          color: theme.colorError,
          child: const AntdIcon(AntIcons.closeOutlined, size: 24),
        ),
        AntBadge(
          count: 4,
          color: theme.colorInfo,
          child: const AntdIcon(AntIcons.infoCircleOutlined, size: 24),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const ColorBadgeDemo();
