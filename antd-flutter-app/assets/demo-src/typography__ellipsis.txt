// @demo: ellipsis
// @title: 省略
// @description: 使用 ellipsis 配置限制显示行数，支持展开/收起与自定义后缀。
// @order: 50
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class EllipsisTypographyDemo extends StatelessWidget {
  const EllipsisTypographyDemo({super.key});

  static const String _longText =
      'Ant Design 是一套企业级 UI 设计语言和 React 组件库。'
      '它提供了丰富的组件、设计资源和规范，帮助设计师和开发者快速构建一致、'
      '高效的中后台产品界面。通过统一的视觉语言和交互模式，团队可以专注于业务本身，'
      '减少重复设计与开发成本。';

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntParagraph(text: _longText, ellipsis: AntEllipsisConfig(rows: 2)),
        AntParagraph(
          text: _longText,
          ellipsis: AntEllipsisConfig(rows: 2, expandable: true),
        ),
        AntParagraph(
          text: _longText,
          ellipsis: AntEllipsisConfig(rows: 1, suffix: '... 更多'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const EllipsisTypographyDemo();
