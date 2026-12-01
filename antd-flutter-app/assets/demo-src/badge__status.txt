// @demo: status
// @title: 状态点
// @description: 用不同颜色的状态点表示运行状态。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class StatusBadgeDemo extends StatelessWidget {
  const StatusBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AntBadge(status: AntBadgeStatus.success, text: '成功'),
        SizedBox(height: 12),
        AntBadge(status: AntBadgeStatus.processing, text: '处理中'),
        SizedBox(height: 12),
        AntBadge(status: AntBadgeStatus.warning, text: '警告'),
        SizedBox(height: 12),
        AntBadge(status: AntBadgeStatus.error, text: '错误'),
        SizedBox(height: 12),
        AntBadge(status: AntBadgeStatus.standard, text: '默认'),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const StatusBadgeDemo();
