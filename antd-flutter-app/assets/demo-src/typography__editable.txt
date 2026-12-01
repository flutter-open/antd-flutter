// @demo: editable
// @title: 可编辑
// @description: 设置 editable 后文本可进入编辑态，桌面端支持编辑与取消。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class EditableTypographyDemo extends StatelessWidget {
  const EditableTypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntParagraph(text: '点击编辑图标可修改这段文本。', editable: true),
        AntParagraph(
          text: '这段文本支持自定义编辑配置。',
          editable: true,
          editConfig: AntEditConfig(text: '初始编辑内容'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const EditableTypographyDemo();
