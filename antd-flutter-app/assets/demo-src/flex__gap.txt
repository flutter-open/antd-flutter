// @demo: gap
// @title: 设置间隙
// @description: 使用 gap 设置子元素之间的间距，支持预设与自定义。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GapFlexDemo extends StatelessWidget {
  const GapFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const AntText(text: 'small', type: AntTypographyType.secondary),
        const SizedBox(height: 8),
        AntFlex(
          gap: const AntFlexGap.small(),
          children: const <Widget>[
            AntButton(onTap: null, child: Text('按钮')),
            AntButton(onTap: null, child: Text('按钮')),
          ],
        ),
        const SizedBox(height: 16),
        const AntText(text: 'large', type: AntTypographyType.secondary),
        const SizedBox(height: 8),
        AntFlex(
          gap: const AntFlexGap.large(),
          children: const <Widget>[
            AntButton(onTap: null, child: Text('按钮')),
            AntButton(onTap: null, child: Text('按钮')),
          ],
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const GapFlexDemo();
