// @demo: clear
// @title: 可清除
// @description: 开启 allowClear 清除已选路径。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Node {
  const _Node(this.label, [this.children = const <_Node>[]]);
  final String label;
  final List<_Node> children;
}

Widget buildDemo(BuildContext context) {
  const data = <_Node>[
    _Node('前端', <_Node>[_Node('Flutter'), _Node('React')]),
    _Node('后端', <_Node>[_Node('Java'), _Node('Go')]),
  ];
  return SizedBox(
    width: 240,
    child: AntCascader<_Node>(
      dataSource: data,
      allowClear: true,
      keyOf: (node) => node.label,
      childrenOf: (node) => node.children,
      labelBuilder: (context, node) => Text(node.label),
      placeholder: '请选择技术方向',
    ),
  );
}
