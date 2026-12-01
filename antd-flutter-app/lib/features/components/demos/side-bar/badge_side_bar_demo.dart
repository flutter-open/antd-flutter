// @demo: badge
// @title: 带角标
// @description: 通过 badgeTextOf 展示数量。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 220,
    child: AntSideBar<String>(
      items: const <String>['收件箱', '已发送', '草稿箱'],
      defaultActiveKey: '收件箱',
      badgeTextOf: (item) => item == '收件箱' ? '8' : null,
      titleBuilder: (_, String item, int index) => Text(item),
    ),
  );
}
