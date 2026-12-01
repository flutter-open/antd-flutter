// @demo: multiple
// @title: 多列
// @description: 同时选择多列数据。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 220,
    child: AntPickerView<String>(
      columns: <AntPickerColumn<String>>[
        AntPickerColumn<String>(dataSource: const <String>['浙江', '江苏', '广东']),
        AntPickerColumn<String>(dataSource: const <String>['杭州', '南京', '广州']),
      ],
    ),
  );
}
