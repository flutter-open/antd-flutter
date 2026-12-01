// @demo: text-link
// @title: 文本与链接
// @description: 通过 type、code、mark、underline、delete、strong、keyboard、italic 等属性组合出丰富的文本样式。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TextLinkTypographyDemo extends StatelessWidget {
  const TextLinkTypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntParagraph(
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              AntText(text: 'Ant Design'),
              AntText(text: 'Ant Design', type: AntTypographyType.secondary),
              AntText(text: 'Ant Design', type: AntTypographyType.success),
              AntText(text: 'Ant Design', type: AntTypographyType.warning),
              AntText(text: 'Ant Design', type: AntTypographyType.danger),
              AntText(text: 'Ant Design', disabled: true),
              AntText(text: 'Ant Design', mark: true),
              AntText(text: 'Ant Design', code: true),
              AntText(text: 'Ant Design', underline: true),
              AntText(text: 'Ant Design', delete: true),
              AntText(text: 'Ant Design', strong: true),
              AntText(text: 'Ant Design', italic: true),
              AntText(text: 'Ant Design', keyboard: true),
            ],
          ),
        ),
        AntParagraph(
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              AntLink(text: 'Ant Design', onTap: () {}),
              AntLink(text: 'Ant Design', disabled: true),
              AntText(text: '可复制文本', copyable: true),
            ],
          ),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const TextLinkTypographyDemo();
