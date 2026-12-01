// @demo: basic
// @title: 语法糖
// @description: 通过 type 语法糖，使用预设的按钮样式：主按钮、次按钮、虚线按钮、文本按钮和链接按钮。推荐主按钮在同一个操作区域最多出现一次。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicButtonDemo extends StatelessWidget {
  const BasicButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () {},
          child: const Text('Primary Button'),
        ),
        AntButton(onTap: () {}, child: const Text('Default Button')),
        AntButton(
          type: AntButtonType.dashed,
          onTap: () {},
          child: const Text('Dashed Button'),
        ),
        AntButton(
          type: AntButtonType.text,
          onTap: () {},
          child: const Text('Text Button'),
        ),
        AntButton(
          type: AntButtonType.link,
          onTap: () {},
          child: const Text('Link Button'),
        ),
      ],
    );
  }
}

/// 固定入口：生成器只认这个函数。
Widget buildDemo(BuildContext context) => const BasicButtonDemo();
