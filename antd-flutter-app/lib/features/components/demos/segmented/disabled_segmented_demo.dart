// @demo: disabled
// @title: 禁用
// @description: 禁用整个分段控制器或单个选项。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      AntSegmented<String>(
        options: const <String>['全部', '进行中', '已完成'],
        defaultValue: '全部',
        disabledOf: (item) => item == '已完成',
      ),
      const SizedBox(height: 12),
      const AntSegmented<String>(
        options: <String>['选项一', '选项二'],
        defaultValue: '选项一',
        disabled: true,
      ),
    ],
  );
}
