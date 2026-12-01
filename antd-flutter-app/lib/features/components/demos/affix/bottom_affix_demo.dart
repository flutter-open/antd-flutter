// @demo: bottom
// @title: 固定在底部
// @description: 设置 offsetBottom 固定在视口底部。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 180,
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (var i = 0; i < 8; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('可滚动内容 ${i + 1}'),
            ),
          AntAffix(
            offsetTop: null,
            offsetBottom: 0,
            child: AntButton(
              type: AntButtonType.primary,
              child: const Text('固定在底部'),
            ),
          ),
        ],
      ),
    ),
  );
}
