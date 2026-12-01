// @demo: basic
// @title: 基本用法
// @description: 展示数值、前缀与后缀。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicStatisticDemo extends StatelessWidget {
  const BasicStatisticDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 32,
      runSpacing: 24,
      children: <Widget>[
        AntStatistic(title: '活跃用户', value: 112893),
        AntStatistic(
          title: '账户余额',
          value: 112893.12,
          precision: 2,
          prefix: Text('¥ '),
        ),
        AntStatistic(title: '转化率', value: 68.5, suffix: Text('%')),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicStatisticDemo();
