// @demo: bordered
// @title: 带边框
// @description: 展示带边框与加载态的列表。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  const items = <String>['消息通知', '账号安全', '隐私设置'];
  return AntList<String>(
    items: items,
    bordered: true,
    itemBuilder: (context, item, index) => AntListItem(
      content: Text(item),
      extra: const Icon(Icons.chevron_right, size: 18),
    ),
  );
}
