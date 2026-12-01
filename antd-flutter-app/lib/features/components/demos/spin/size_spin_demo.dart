// @demo: size
// @title: 尺寸
// @description: 使用不同尺寸的加载指示器。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const Row(
    children: <Widget>[
      AntSpin(size: AntSpinSize.small),
      SizedBox(width: 24),
      AntSpin(size: AntSpinSize.middle),
      SizedBox(width: 24),
      AntSpin(size: AntSpinSize.large),
    ],
  );
}
