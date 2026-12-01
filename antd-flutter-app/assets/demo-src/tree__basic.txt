// @demo: basic
// @title: 基本用法
// @description: 展示层级树结构。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Node {
  const _Node(this.title, [this.children = const <_Node>[]]);
  final String title;
  final List<_Node> children;
}

Widget buildDemo(BuildContext context) {
  const data = <_Node>[
    _Node('组件', <_Node>[_Node('通用'), _Node('布局'), _Node('导航')]),
    _Node('设计', <_Node>[_Node('色彩'), _Node('字体')]),
  ];
  return AntTree<_Node>(
    dataSource: data,
    keyOf: (node) => node.title,
    titleBuilder: (context, _Node node) => Text(node.title),
    childrenOf: (node) => node.children,
    defaultExpandAll: true,
  );
}
