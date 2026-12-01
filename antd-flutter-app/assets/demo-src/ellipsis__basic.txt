// @demo: basic
// @title: 单行省略
// @description: 内容超出宽度时以省略号截断。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntEllipsis(
    content: 'Ant Design 是一套企业级 UI 设计语言和 React 组件库，致力于提升企业级中后台产品的设计效率与用户体验。',
    rows: 1,
  );
}
