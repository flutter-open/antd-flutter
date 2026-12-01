// @demo: block
// @title: 撑满宽度
// @description: 设置 block 让分段控制器撑满父容器。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    width: double.infinity,
    child: AntSegmented<String>(
      block: true,
      options: const <String>['列表', '卡片', '表格'],
      defaultValue: '列表',
    ),
  );
}
