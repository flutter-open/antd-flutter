// @demo: basic
// @title: 基础用法
// @description: 按钮的基础用法，通过 type 切换主次按钮。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicButtonDemo extends StatelessWidget {
  const BasicButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(12),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () {},
          child: const Text('主按钮'),
        ),
        AntButton(onTap: () {}, child: const Text('默认按钮')),
        AntButton(
          type: AntButtonType.dashed,
          onTap: () {},
          child: const Text('虚线按钮'),
        ),
        AntButton(
          type: AntButtonType.text,
          onTap: () {},
          child: const Text('文本按钮'),
        ),
        AntButton(
          type: AntButtonType.link,
          onTap: () {},
          child: const Text('链接按钮'),
        ),
      ],
    );
  }
}

/// 固定入口：生成器只认这个函数。
Widget buildDemo(BuildContext context) => const BasicButtonDemo();
