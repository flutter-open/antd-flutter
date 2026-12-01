// @demo: wrap
// @title: 自动换行
// @description: 设置 wrap 后，子元素在空间不足时自动换行。
// @order: 50
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class WrapSpaceDemo extends StatelessWidget {
  const WrapSpaceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      wrap: true,
      size: const AntSpaceSize.all(8),
      children: <Widget>[
        for (final label in <String>[
          'Ant Design',
          'Flutter',
          '组件',
          '设计',
          '主题',
          '响应式',
        ])
          AntTag(child: label),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const WrapSpaceDemo();
