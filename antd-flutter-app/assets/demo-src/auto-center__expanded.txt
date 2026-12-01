// @demo: expanded
// @title: 占据剩余空间
// @description: 在弹性布局中填充剩余空间并居中。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return SizedBox(
    height: 160,
    child: Column(
      children: <Widget>[
        const Text('顶部内容'),
        const AntAutoCenter(expanded: true, child: Text('占满剩余空间并居中')),
        const Text('底部内容'),
      ],
    ),
  );
}
