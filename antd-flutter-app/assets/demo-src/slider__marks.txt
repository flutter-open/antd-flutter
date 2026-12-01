// @demo: marks
// @title: 带刻度
// @description: 通过 marks 显示刻度标记。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class MarksSliderDemo extends StatelessWidget {
  const MarksSliderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 250,
      child: AntSlider<int>(
        defaultValue: 50,
        marks: <int>[0, 25, 50, 75, 100],
        tooltipVisible: true,
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const MarksSliderDemo();
