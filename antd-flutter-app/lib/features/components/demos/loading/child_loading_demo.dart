// @demo: child
// @title: 包裹内容
// @description: 在内容上叠加加载动画。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntLoading(size: 24, child: AntCard(child: Text('加载中的内容')));
}
