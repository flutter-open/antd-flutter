// @demo: wrap
// @title: 自动换行
// @description: 设置 wrap 后，子元素在主轴空间不足时自动换行。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class WrapFlexDemo extends StatelessWidget {
  const WrapFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      wrap: true,
      gap: const AntFlexGap.all(8),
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

Widget buildDemo(BuildContext context) => const WrapFlexDemo();
