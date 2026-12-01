// @demo: basic
// @title: 基本用法
// @description: 在内容上覆盖半透明遮罩。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 160,
    child: AntMask(
      visible: true,
      fullScreen: false,
      child: Container(
        color: AntTheme.of(context).colorFillQuaternary,
        alignment: Alignment.center,
        child: const Text('遮罩下的内容'),
      ),
    ),
  );
}
