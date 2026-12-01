// @demo: extra
// @title: 操作区
// @description: 通过 extra 添加操作按钮，children 展示补充内容。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ExtraResultDemo extends StatelessWidget {
  const ExtraResultDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntResult(
      status: AntResultStatus.success,
      title: '发布成功',
      subTitle: '版本 1.2.0 已发布到生产环境。',
      extra: AntSpace(
        children: <Widget>[
          AntButton(
            type: AntButtonType.primary,
            onTap: () {},
            child: const Text('查看详情'),
          ),
          AntButton(onTap: () {}, child: const Text('返回列表')),
        ],
      ),
      children: AntCard(
        title: const Text('发布信息'),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('版本：1.2.0'),
            SizedBox(height: 8),
            Text('发布人：张三'),
            SizedBox(height: 8),
            Text('发布时间：2026-12-02 01:00'),
          ],
        ),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const ExtraResultDemo();
