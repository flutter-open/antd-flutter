// @demo: custom
// @title: 自定义样式
// @description: 调整颜色、字号与旋转角度。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return SizedBox(
    width: double.infinity,
    height: 180,
    child: AntWatermark(
      content: '内部资料',
      fontColor: theme.colorError,
      fontSize: 18,
      rotate: -15,
      opacity: 0.25,
      child: AntCard(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Text('自定义水印颜色与旋转角度。'),
        ),
      ),
    ),
  );
}
