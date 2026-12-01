// @demo: simple
// @title: 简单分页
// @description: 设置 simple 只显示前后按钮和页码。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SimplePaginationDemo extends StatelessWidget {
  const SimplePaginationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPagination(total: 50, simple: true);
  }
}

Widget buildDemo(BuildContext context) => const SimplePaginationDemo();
