// @demo: with-text
// @title: 带文字的分割线
// @description: 分割线可以带文字，并支持左、中、右三种对齐方式。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class WithTextDividerDemo extends StatelessWidget {
  const WithTextDividerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntDivider(child: Text('居中')),
        AntDivider(orientation: AntDividerOrientation.left, child: Text('左侧')),
        AntDivider(orientation: AntDividerOrientation.right, child: Text('右侧')),
        AntDivider(plain: true, child: Text('普通正文')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const WithTextDividerDemo();
