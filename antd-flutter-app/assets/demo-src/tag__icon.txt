// @demo: icon
// @title: 带图标
// @description: 通过 icon 在标签文字前添加图标。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class IconTagDemo extends StatelessWidget {
  const IconTagDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      wrap: true,
      size: const AntSpaceSize.all(8),
      children: <Widget>[
        AntTag(
          icon: const AntdIcon(AntIcons.checkCircleOutlined),
          color: AntTagColor.success,
          child: '已完成',
        ),
        AntTag(
          icon: const AntdIcon(AntIcons.syncOutlined),
          color: AntTagColor.processing,
          child: '同步中',
        ),
        AntTag(
          icon: const AntdIcon(AntIcons.clockCircleOutlined),
          color: AntTagColor.warning,
          child: '待处理',
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const IconTagDemo();
