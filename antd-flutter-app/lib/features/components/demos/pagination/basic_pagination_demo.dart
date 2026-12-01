// @demo: basic
// @title: 基本用法
// @description: 基础分页，通过 total 设置总条数。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicPaginationDemo extends StatelessWidget {
  const BasicPaginationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPagination(total: 50);
  }
}

Widget buildDemo(BuildContext context) => const BasicPaginationDemo();
