// @demo: expand
// @title: 多行展开
// @description: 多行省略并提供展开/收起操作。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntEllipsis(
    content:
        '这是一段较长的说明文字，用于演示多行省略效果。内容会在达到指定行数后截断，并提供展开与收起按钮，帮助用户在有限空间内查看更多信息。',
    rows: 2,
    expandText: '展开',
    collapseText: '收起',
  );
}
