// @demo: basic
// @title: 基本用法
// @description: 通过 AntdIcon 与 AntIcons 使用语义化矢量图标，可设置尺寸与颜色。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicIconDemo extends StatelessWidget {
  const BasicIconDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    const List<IconData> icons = <IconData>[
      AntIcons.searchOutlined,
      AntIcons.homeOutlined,
      AntIcons.settingOutlined,
      AntIcons.likeOutlined,
      AntIcons.starOutlined,
      AntIcons.deleteOutlined,
      AntIcons.downloadOutlined,
      AntIcons.heartOutlined,
      AntIcons.checkCircleOutlined,
      AntIcons.smileOutlined,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntFlex(
          gap: const AntFlexGap.all(16),
          wrap: true,
          children: <Widget>[
            for (final IconData icon in icons)
              AntdIcon(icon, size: 24, color: theme.colorTextSecondary),
          ],
        ),
        const SizedBox(height: 24),
        AntFlex(
          gap: const AntFlexGap.all(16),
          wrap: true,
          children: <Widget>[
            AntdIcon(AntIcons.heartOutlined, size: 20, color: theme.colorError),
            AntdIcon(
              AntIcons.starOutlined,
              size: 24,
              color: theme.colorWarning,
            ),
            AntdIcon(
              AntIcons.checkCircleOutlined,
              size: 28,
              color: theme.colorSuccess,
            ),
            AntdIcon(
              AntIcons.infoCircleOutlined,
              size: 32,
              color: theme.colorPrimary,
            ),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicIconDemo();
