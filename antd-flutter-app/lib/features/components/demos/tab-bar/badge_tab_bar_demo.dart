// @demo: badge
// @title: 带角标
// @description: 通过 badgeTextOf 展示未读数量。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntTabBar<String>(
    items: <String>['消息', '通讯录', '我的'],
    defaultActiveKey: '消息',
    badgeTextOf: _badge,
    titleBuilder: _title,
    iconBuilder: _icon,
  );
}

String? _badge(String item) => item == '消息' ? '5' : null;

Widget _title(BuildContext context, String item, int index) => Text(item);

Widget _icon(BuildContext context, String item) => AntdIcon(
  item == '消息'
      ? AntIcons.messageOutlined
      : item == '通讯录'
      ? AntIcons.teamOutlined
      : AntIcons.userOutlined,
  size: 20,
);
