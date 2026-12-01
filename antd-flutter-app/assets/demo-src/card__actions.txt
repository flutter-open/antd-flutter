// @demo: actions
// @title: 操作栏
// @description: 通过 actions 与 actionBuilder 自定义底部操作区。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ActionsCardDemo extends StatelessWidget {
  const ActionsCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCard<String>(
      title: const Text('卡片标题'),
      actions: const <String>['编辑', '分享', '更多'],
      actionBuilder: (BuildContext context, String action, int index) =>
          Text(action),
      child: const Text('底部操作区可以自定义图标与交互。'),
    );
  }
}

Widget buildDemo(BuildContext context) => const ActionsCardDemo();
