// @demo: line
// @title: 线形进度条
// @description: 通过 percent 展示进度，支持成功与异常状态。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LineProgressDemo extends StatelessWidget {
  const LineProgressDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntProgress(percent: 30),
        SizedBox(height: 16),
        AntProgress(percent: 50),
        SizedBox(height: 16),
        AntProgress(percent: 100, status: AntProgressStatus.success),
        SizedBox(height: 16),
        AntProgress(percent: 70, status: AntProgressStatus.exception),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LineProgressDemo();
