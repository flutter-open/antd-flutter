// @demo: custom
// @title: 自定义描述
// @description: 自定义描述文案，并在底部添加操作按钮。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class CustomEmptyDemo extends StatelessWidget {
  const CustomEmptyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntEmpty(
      description: '还没有创建任何项目',
      child: AntButton(
        type: AntButtonType.primary,
        onTap: () {},
        child: const Text('新建项目'),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const CustomEmptyDemo();
