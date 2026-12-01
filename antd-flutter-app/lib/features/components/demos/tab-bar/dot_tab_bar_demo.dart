// @demo: dot
// @title: 红点
// @description: 通过 badgeDotOf 展示红点。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntTabBar<String>(
    items: <String>['工作台', '消息', '我的'],
    defaultActiveKey: '工作台',
    badgeDotOf: _dot,
    titleBuilder: _title,
    iconBuilder: _icon,
  );
}

bool _dot(String item) => item == '消息';

Widget _title(BuildContext context, String item, int index) => Text(item);

Widget _icon(BuildContext context, String item) => AntdIcon(
  item == '工作台'
      ? AntIcons.appstoreOutlined
      : item == '消息'
      ? AntIcons.messageOutlined
      : AntIcons.userOutlined,
  size: 20,
);
