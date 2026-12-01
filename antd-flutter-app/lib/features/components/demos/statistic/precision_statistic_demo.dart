// @demo: precision
// @title: 小数与千分位
// @description: 通过 precision 控制小数位，默认使用千分位分组。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PrecisionStatisticDemo extends StatelessWidget {
  const PrecisionStatisticDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 32,
      runSpacing: 24,
      children: <Widget>[
        AntStatistic(title: '总金额', value: 1234567.891, precision: 3),
        AntStatistic(title: '无分隔符', value: 1234567, groupSeparator: ''),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const PrecisionStatisticDemo();
