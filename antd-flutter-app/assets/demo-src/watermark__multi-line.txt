// @demo: multi-line
// @title: 多行水印
// @description: content 传入字符串列表展示多行文字。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    width: double.infinity,
    height: 180,
    child: AntWatermark(
      content: const <String>['Ant Design', 'Flutter'],
      gapY: 80,
      child: AntCard(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Text('多行水印适合展示品牌名与版本号。'),
        ),
      ),
    ),
  );
}
