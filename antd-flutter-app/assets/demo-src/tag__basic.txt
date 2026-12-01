// @demo: basic
// @title: 基本用法
// @description: 使用预设颜色区分标签状态，也可以设置自定义颜色。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicTagDemo extends StatelessWidget {
  const BasicTagDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntSpace(
      wrap: true,
      size: const AntSpaceSize.all(8),
      children: <Widget>[
        const AntTag(child: '默认'),
        const AntTag(color: AntTagColor.success, child: '成功'),
        const AntTag(color: AntTagColor.processing, child: '处理中'),
        const AntTag(color: AntTagColor.warning, child: '警告'),
        const AntTag(color: AntTagColor.error, child: '错误'),
        AntTag(customColor: AntTheme.of(context).colorPrimary, child: '自定义'),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicTagDemo();
