// @demo: circle
// @title: 圆形进度条
// @description: 设置 type 为 circle，展示环形进度。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class CircleProgressDemo extends StatelessWidget {
  const CircleProgressDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntFlex(
      wrap: true,
      gap: AntFlexGap.all(24),
      children: <Widget>[
        AntProgress(type: AntProgressType.circle, percent: 25),
        AntProgress(type: AntProgressType.circle, percent: 50),
        AntProgress(type: AntProgressType.circle, percent: 75),
        AntProgress(
          type: AntProgressType.circle,
          percent: 100,
          status: AntProgressStatus.success,
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const CircleProgressDemo();
