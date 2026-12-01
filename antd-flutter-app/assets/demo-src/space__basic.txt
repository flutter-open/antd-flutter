// @demo: basic
// @title: 基本用法
// @description: 相邻组件之间保持统一间距。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicSpaceDemo extends StatelessWidget {
  const BasicSpaceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          onTap: () {},
          child: const Text('主要'),
        ),
        AntButton(onTap: () {}, child: const Text('次要')),
        AntButton(
          type: AntButtonType.dashed,
          onTap: () {},
          child: const Text('虚线'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicSpaceDemo();
