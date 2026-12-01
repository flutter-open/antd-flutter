// @demo: closable
// @title: 可关闭
// @description: 设置 closable 后标签右侧出现关闭按钮。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ClosableTagDemo extends StatelessWidget {
  const ClosableTagDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      wrap: true,
      size: const AntSpaceSize.all(8),
      children: <Widget>[
        AntTag(child: '可关闭', closable: true),
        AntTag(color: AntTagColor.success, child: '成功', closable: true),
        AntTag(color: AntTagColor.processing, child: '处理中', closable: true),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const ClosableTagDemo();
