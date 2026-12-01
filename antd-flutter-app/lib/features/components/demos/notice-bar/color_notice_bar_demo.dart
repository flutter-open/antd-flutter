// @demo: color
// @title: 自定义颜色
// @description: 设置通知栏颜色与关闭按钮。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntNoticeBar(
    content: '当前网络较慢，部分数据可能延迟加载。',
    color: AntNoticeBarColor.alert,
    closeable: true,
  );
}
