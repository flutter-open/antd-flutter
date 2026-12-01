// @demo: loading
// @title: 加载中
// @description: 设置 loading 展示骨架占位。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingStatisticDemo extends StatelessWidget {
  const LoadingStatisticDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 32,
      children: <Widget>[
        AntStatistic(title: '加载中', loading: true),
        AntStatistic(title: '已完成', value: 9320),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingStatisticDemo();
