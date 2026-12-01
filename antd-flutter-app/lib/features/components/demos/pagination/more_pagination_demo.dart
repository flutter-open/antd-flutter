// @demo: more
// @title: 更多分页
// @description: 显示总数、每页条数切换与快速跳转。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class MorePaginationDemo extends StatelessWidget {
  const MorePaginationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntPagination(
      total: 500,
      showTotal: true,
      showSizeChanger: true,
      showQuickJumper: true,
    );
  }
}

Widget buildDemo(BuildContext context) => const MorePaginationDemo();
