// @demo: icon
// @title: 图标按钮
// @description: 通过 icon 与 iconPlacement 控制图标位置。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class IconButtonDemo extends StatelessWidget {
  const IconButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(12),
      wrap: true,
      children: <Widget>[
        AntButton(
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () {},
          child: const Text('搜索'),
        ),
        AntButton(
          type: AntButtonType.primary,
          icon: const AntdIcon(AntIcons.plusOutlined),
          onTap: () {},
          child: const Text('新增'),
        ),
        AntButton(
          icon: const AntdIcon(AntIcons.downloadOutlined),
          iconPlacement: AntButtonIconPlacement.end,
          onTap: () {},
          child: const Text('下载'),
        ),
        AntButton(
          type: AntButtonType.primary,
          shape: AntButtonShape.circle,
          icon: const AntdIcon(AntIcons.plusOutlined),
          onTap: () {},
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const IconButtonDemo();
