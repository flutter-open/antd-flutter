// @demo: hoverable
// @title: 悬浮卡片
// @description: 设置 hoverable 后鼠标悬浮时阴影加深。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class HoverableCardDemo extends StatelessWidget {
  const HoverableCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntCard(
      hoverable: true,
      child: SizedBox(
        width: double.infinity,
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AntText(text: '卡片标题', strong: true),
            SizedBox(height: 8),
            AntText(text: '鼠标移入查看悬浮效果。', type: AntTypographyType.secondary),
          ],
        ),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const HoverableCardDemo();
