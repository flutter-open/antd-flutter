// @demo: separator
// @title: 自定义分隔符
// @description: 通过 separator 或 separatorWidget 自定义分隔符。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      const AntBreadcrumb<String>(
        items: <String>['首页', '设计', '色彩'],
        separator: '>',
      ),
      const SizedBox(height: 12),
      AntBreadcrumb<String>(
        items: const <String>['首页', '组件', '导航'],
        separatorWidget: const AntdIcon(AntIcons.arrowRightOutlined, size: 12),
      ),
    ],
  );
}
