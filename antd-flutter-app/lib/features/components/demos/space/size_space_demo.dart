// @demo: size
// @title: 间距大小
// @description: 支持 small、middle、large 预设，也可传入自定义间距。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SizeSpaceDemo extends StatelessWidget {
  const SizeSpaceDemo({super.key});

  Widget _row(String label, AntSpaceSize size) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntText(text: label, type: AntTypographyType.secondary),
        const SizedBox(height: 8),
        AntSpace(
          size: size,
          children: const <Widget>[
            AntButton(onTap: null, child: Text('按钮')),
            AntButton(onTap: null, child: Text('按钮')),
            AntButton(onTap: null, child: Text('按钮')),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _row('small', const AntSpaceSize.small()),
        _row('middle', const AntSpaceSize.middle()),
        _row('large', const AntSpaceSize.large()),
        _row('自定义 40', const AntSpaceSize.all(40)),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SizeSpaceDemo();
