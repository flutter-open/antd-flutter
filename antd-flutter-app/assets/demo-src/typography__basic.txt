// @demo: basic
// @title: 基础用法
// @description: 使用 AntTitle 与 AntParagraph 展示标题和段落，标题支持 h1 到 h5 五个层级。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicTypographyDemo extends StatelessWidget {
  const BasicTypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntTitle('h1. Ant Design', level: AntTitleLevel.h1),
        AntTitle('h2. Ant Design', level: AntTitleLevel.h2),
        AntTitle('h3. Ant Design', level: AntTitleLevel.h3),
        AntTitle('h4. Ant Design', level: AntTitleLevel.h4),
        AntTitle('h5. Ant Design', level: AntTitleLevel.h5),
        AntParagraph(
          text:
              'Ant Design 是一套企业级 UI 设计语言和 React 组件库，'
              '致力于提升企业级中后台产品的设计效率与用户体验。',
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicTypographyDemo();
