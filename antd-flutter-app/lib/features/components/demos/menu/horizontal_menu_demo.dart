// @demo: horizontal
// @title: 水平菜单
// @description: 设置 mode 为 horizontal 作为顶部导航。
// @order: 20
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
    children: <_MenuNode>[_MenuNode('Button 按钮'), _MenuNode('Icon 图标')],
  ),
  _MenuNode('设计'),
];

class HorizontalMenuDemo extends StatelessWidget {
  const HorizontalMenuDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntMenu<_MenuNode>(
        mode: AntMenuMode.horizontal,
        items: _items,
        keyOf: (_MenuNode item) => item.label,
        labelBuilder: (_, _MenuNode item, _) => Text(item.label),
        childrenOf: (_MenuNode item) => item.children,
        defaultSelectedKeys: const <Object>['首页'],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const HorizontalMenuDemo();
