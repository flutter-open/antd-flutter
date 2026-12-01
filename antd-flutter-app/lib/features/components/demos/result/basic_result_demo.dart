// @demo: basic
// @title: 基本用法
// @description: 通过 status 展示成功、信息、警告与错误四种结果。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicResultDemo extends StatelessWidget {
  const BasicResultDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntResult(
          status: AntResultStatus.success,
          title: '操作成功',
          subTitle: '提交已完成，结果将在稍后同步。',
        ),
        SizedBox(height: 24),
        AntResult(
          status: AntResultStatus.info,
          title: '等待处理',
          subTitle: '任务已进入队列，请耐心等待。',
        ),
        SizedBox(height: 24),
        AntResult(
          status: AntResultStatus.warning,
          title: '存在风险',
          subTitle: '当前配置可能影响线上服务。',
        ),
        SizedBox(height: 24),
        AntResult(
          status: AntResultStatus.error,
          title: '提交失败',
          subTitle: '请检查网络后重试。',
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicResultDemo();
