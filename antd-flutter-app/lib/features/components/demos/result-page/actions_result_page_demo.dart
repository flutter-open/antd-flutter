// @demo: actions
// @title: 操作按钮
// @description: 在结果页中提供后续操作。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntResultPage(
    status: AntResultPageStatus.error,
    title: '提交失败',
    description: const <Widget>[Text('请检查网络后重试。')],
    buttons: <Widget>[
      AntButton(
        type: AntButtonType.primary,
        onTap: () {},
        child: const Text('重新提交'),
      ),
      AntButton(onTap: () {}, child: const Text('返回')),
    ],
  );
}
