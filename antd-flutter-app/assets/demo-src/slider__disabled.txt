// @demo: disabled
// @title: 禁用与步长
// @description: 禁用状态及固定步长。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DisabledSliderDemo extends StatelessWidget {
  const DisabledSliderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AntSlider(defaultValue: 60, step: 10, tooltipVisible: true),
          SizedBox(height: 24),
          AntSlider(defaultValue: 30, disabled: true),
        ],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const DisabledSliderDemo();
