// @demo: basic
// @title: 基本用法
// @description: 底部标签栏，用于一级页面切换。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntTabBar<String>(
    items: <String>['首页', '组件', '设置'],
    defaultActiveKey: '首页',
    titleBuilder: _title,
    iconBuilder: _icon,
    activeIconBuilder: _activeIcon,
  );
}

Widget _title(BuildContext context, String item, int index) => Text(item);

Widget _icon(BuildContext context, String item) => AntdIcon(
  item == '首页'
      ? AntIcons.homeOutlined
      : item == '组件'
      ? AntIcons.appstoreOutlined
      : AntIcons.settingOutlined,
  size: 20,
);

Widget _activeIcon(BuildContext context, String item) => AntdIcon(
  item == '首页'
      ? AntIcons.homeFilled
      : item == '组件'
      ? AntIcons.appstoreFilled
      : AntIcons.settingFilled,
  size: 20,
);
