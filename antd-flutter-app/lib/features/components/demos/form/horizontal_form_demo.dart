// @demo: horizontal
// @title: 水平布局
// @description: 设置 layout 为 horizontal 并控制标签宽度。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntForm(
    layout: AntFormLayout.horizontal,
    labelWidth: 72,
    children: <Widget>[
      AntFormItem<String>(
        name: 'nickname',
        label: '昵称',
        builder: (field) => AntInput(
          value: field.value ?? '',
          placeholder: '请输入昵称',
          onChange: field.didChange,
        ),
      ),
      AntFormItem<String>(
        name: 'city',
        label: '城市',
        builder: (field) => AntInput(
          value: field.value ?? '',
          placeholder: '请输入城市',
          onChange: field.didChange,
        ),
      ),
    ],
  );
}
