// @demo: dark
// @title: 暗色菜单
// @description: 设置 theme 为 dark 使用暗色菜单。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _MenuNode {
  const _MenuNode(this.label, {this.children = const <_MenuNode>[]});
  final String label;
  final List<_MenuNode> children;
}

const List<_MenuNode> _items = <_MenuNode>[
  _MenuNode('导航一'),
  _MenuNode('导航二'),
  _MenuNode('导航三', children: <_MenuNode>[_MenuNode('选项一'), _MenuNode('选项二')]),
];

class DarkMenuDemo extends StatelessWidget {
  const DarkMenuDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntMenu<_MenuNode>(
      theme: AntMenuTheme.dark,
      items: _items,
      keyOf: (_MenuNode item) => item.label,
      labelBuilder: (_, _MenuNode item, _) => Text(item.label),
      childrenOf: (_MenuNode item) => item.children,
      defaultOpenKeys: const <Object>['导航三'],
      defaultSelectedKeys: const <Object>['导航一'],
    );
  }
}

Widget buildDemo(BuildContext context) => const DarkMenuDemo();
