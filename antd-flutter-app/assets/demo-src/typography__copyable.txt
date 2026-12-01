// @demo: copyable
// @title: 可复制
// @description: 设置 copyable 后文本右侧出现复制按钮，点击即可复制内容。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class CopyableTypographyDemo extends StatelessWidget {
  const CopyableTypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntParagraph(text: 'Ant Design 是一套企业级 UI 设计语言。', copyable: true),
        AntParagraph(
          text: '这段文本支持自定义复制内容。',
          copyable: true,
          copyConfig: AntCopyConfig(text: '自定义复制内容'),
        ),
        AntText(text: '行内可复制文本', copyable: true),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const CopyableTypographyDemo();
