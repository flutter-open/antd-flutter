// @demo: checkable
// @title: 可勾选
// @description: 开启 checkable 支持多选。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Node {
  const _Node(this.title, [this.children = const <_Node>[]]);
  final String title;
  final List<_Node> children;
}

Widget buildDemo(BuildContext context) {
  const data = <_Node>[
    _Node('权限', <_Node>[_Node('查看'), _Node('编辑'), _Node('删除')]),
  ];
  return AntTree<_Node>(
    dataSource: data,
    checkable: true,
    defaultExpandAll: true,
    keyOf: (node) => node.title,
    titleBuilder: (context, _Node node) => Text(node.title),
    childrenOf: (node) => node.children,
  );
}
