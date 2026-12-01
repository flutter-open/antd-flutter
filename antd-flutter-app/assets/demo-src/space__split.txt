// @demo: split
// @title: 分隔符
// @description: 使用 split 在相邻元素之间插入分隔符。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SplitSpaceDemo extends StatelessWidget {
  const SplitSpaceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      split: const SizedBox(
        height: 16,
        child: AntDivider(type: AntDividerType.vertical),
      ),
      children: <Widget>[
        AntLink(text: '链接一', onTap: () {}),
        AntLink(text: '链接二', onTap: () {}),
        AntLink(text: '链接三', onTap: () {}),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SplitSpaceDemo();
