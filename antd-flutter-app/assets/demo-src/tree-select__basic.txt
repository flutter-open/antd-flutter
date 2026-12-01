// @demo: basic
// @title: 基本用法
// @description: 在树形数据中选择节点。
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
    _Node('设计', <_Node>[_Node('色彩'), _Node('字体')]),
    _Node('研发', <_Node>[_Node('Flutter'), _Node('Web')]),
  ];
  return AntTreeSelect<_Node>(
    dataSource: data,
    keyOf: (node) => node.title,
    labelOf: (node) => node.title,
    childrenOf: (node) => node.children,
    placeholder: '请选择节点',
  );
}
