// @demo: basic
// @title: 基本用法
// @description: 在内容上叠加文字水印。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    width: double.infinity,
    height: 180,
    child: AntWatermark(
      content: 'Ant Design',
      child: AntCard(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Text('水印会覆盖在内容之上，用于标识版权或使用范围。'),
        ),
      ),
    ),
  );
}
