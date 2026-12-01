// @demo: bottom
// @title: 仅底部
// @description: 只避让底部安全区域。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntSafeArea(
    position: AntSafeAreaPosition.bottom,
    child: AntButton(block: true, child: Text('底部操作')),
  );
}
