// @demo: vertical
// @title: 垂直间距
// @description: 设置 direction 为 vertical，让子元素纵向排列。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class VerticalSpaceDemo extends StatelessWidget {
  const VerticalSpaceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AntTheme.of(context);
    return AntSpace(
      direction: AntSpaceDirection.vertical,
      size: const AntSpaceSize.middle(),
      children: <Widget>[
        for (final text in <String>['第一项', '第二项', '第三项'])
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(theme.s(3)),
            decoration: BoxDecoration(
              color: theme.colorFillQuaternary,
              borderRadius: BorderRadius.circular(theme.borderRadius),
            ),
            child: Text(text),
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const VerticalSpaceDemo();
