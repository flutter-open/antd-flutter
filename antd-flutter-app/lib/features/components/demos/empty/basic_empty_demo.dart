// @demo: basic
// @title: 基本用法
// @description: 无数据时的默认空状态。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicEmptyDemo extends StatelessWidget {
  const BasicEmptyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntEmpty();
  }
}

Widget buildDemo(BuildContext context) => const BasicEmptyDemo();
