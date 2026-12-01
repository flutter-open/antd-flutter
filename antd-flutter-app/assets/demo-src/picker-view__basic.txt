// @demo: basic
// @title: 基本用法
// @description: 滚轮选择单列数据。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 220,
    child: AntPickerView<String>(
      columns: <AntPickerColumn<String>>[
        AntPickerColumn<String>(
          dataSource: <String>['周一', '周二', '周三', '周四', '周五'],
        ),
      ],
    ),
  );
}
