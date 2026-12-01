// @demo: basic
// @title: 基本用法
// @description: 滚动时把内容固定在视口顶部。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 180,
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 40),
          AntAffix(
            child: AntButton(
              type: AntButtonType.primary,
              child: const Text('固定在顶部'),
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < 8; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('可滚动内容 ${i + 1}'),
            ),
        ],
      ),
    ),
  );
}
