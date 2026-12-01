// @demo: opacity
// @title: 自定义透明度
// @description: 调整遮罩透明度。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 160,
    child: AntMask(
      visible: true,
      fullScreen: false,
      opacity: 0.35,
      child: Container(
        color: AntTheme.of(context).colorPrimaryBg,
        alignment: Alignment.center,
        child: const Text('轻遮罩'),
      ),
    ),
  );
}
