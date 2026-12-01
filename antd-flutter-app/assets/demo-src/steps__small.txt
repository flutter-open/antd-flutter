// @demo: small
// @title: 小尺寸
// @description: 设置 size 为 small 使用小尺寸步骤条。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SmallStepsDemo extends StatelessWidget {
  const SmallStepsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntSteps<String>(
        size: AntStepsSize.small,
        current: 2,
        items: const <String>['提交', '审核', '完成'],
        titleBuilder: (_, String item, _) => Text(item),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const SmallStepsDemo();
