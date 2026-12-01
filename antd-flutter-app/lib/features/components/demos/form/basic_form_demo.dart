// @demo: basic
// @title: 基本用法
// @description: 垂直布局的表单，包含必填校验。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntForm(
    layout: AntFormLayout.vertical,
    children: <Widget>[
      AntFormItem<String>(
        name: 'name',
        label: '用户名',
        required: true,
        builder: (field) => AntInput(
          value: field.value ?? '',
          placeholder: '请输入用户名',
          status: field.errorText == null
              ? AntInputStatus.normal
              : AntInputStatus.error,
          onChange: field.didChange,
        ),
      ),
      AntFormItem<String>(
        name: 'email',
        label: '邮箱',
        required: true,
        builder: (field) => AntInput(
          value: field.value ?? '',
          placeholder: '请输入邮箱',
          status: field.errorText == null
              ? AntInputStatus.normal
              : AntInputStatus.error,
          onChange: field.didChange,
        ),
      ),
    ],
  );
}
