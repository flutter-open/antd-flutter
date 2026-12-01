// @demo: builder
// @title: 自定义节点
// @description: 使用 titleBuilder 自定义节点展示。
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
    _Node('组件', <_Node>[_Node('Button'), _Node('Table')]),
  ];
  return AntTreeSelect<_Node>(
    dataSource: data,
    keyOf: (node) => node.title,
    childrenOf: (node) => node.children,
    titleBuilder: (context, node) => Text('· ${node.title}'),
    placeholder: '请选择组件',
  );
}
