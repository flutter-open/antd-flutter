// @demo: basic
// @title: 基本用法
// @description: 内嵌模式菜单，支持子菜单展开与选中。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _MenuNode {
  const _MenuNode(this.label, {this.children = const <_MenuNode>[]});
  final String label;
  final List<_MenuNode> children;
}

const List<_MenuNode> _items = <_MenuNode>[
  _MenuNode('首页'),
  _MenuNode(
    '组件',
    children: <_MenuNode>[
      _MenuNode('Button 按钮'),
      _MenuNode('Icon 图标'),
      _MenuNode('Typography 排版'),
    ],
  ),
  _MenuNode('设置'),
];

class BasicMenuDemo extends StatelessWidget {
  const BasicMenuDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntMenu<_MenuNode>(
      items: _items,
      keyOf: (_MenuNode item) => item.label,
      labelBuilder: (_, _MenuNode item, _) => Text(item.label),
      childrenOf: (_MenuNode item) => item.children,
      defaultOpenKeys: const <Object>['组件'],
      defaultSelectedKeys: const <Object>['Button 按钮'],
      onClick: (_MenuNode item) {},
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicMenuDemo();
