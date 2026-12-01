// @demo: basic
// @title: 基本用法
// @description: 逐级选择省市区。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Node {
  const _Node(this.label, [this.children = const <_Node>[]]);
  final String label;
  final List<_Node> children;
}

Widget buildDemo(BuildContext context) {
  const data = <_Node>[
    _Node('浙江', <_Node>[_Node('杭州'), _Node('宁波')]),
    _Node('江苏', <_Node>[_Node('南京'), _Node('苏州')]),
  ];
  return SizedBox(
    width: 240,
    child: AntCascader<_Node>(
      dataSource: data,
      keyOf: (node) => node.label,
      childrenOf: (node) => node.children,
      labelBuilder: (context, node) => Text(node.label),
      placeholder: '请选择城市',
    ),
  );
}
