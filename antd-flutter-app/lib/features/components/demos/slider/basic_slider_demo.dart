// @demo: basic
// @title: 基本用法
// @description: 基础滑动条。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicSliderDemo extends StatelessWidget {
  const BasicSliderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: AntSlider(defaultValue: 40),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicSliderDemo();
