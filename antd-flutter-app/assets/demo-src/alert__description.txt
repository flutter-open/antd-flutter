// @demo: description
// @title: 带描述
// @description: 通过 description 展示更详细的辅助说明。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class DescriptionAlertDemo extends StatelessWidget {
  const DescriptionAlertDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntAlert(
          message: '数据同步失败',
          description: '请检查网络连接后重试，或联系管理员处理。',
          type: AntAlertType.error,
          showIcon: true,
        ),
        SizedBox(height: 12),
        AntAlert(
          message: '新版本可用',
          description: '当前版本 1.0.0，最新版本 1.1.0，建议尽快更新。',
          type: AntAlertType.info,
          showIcon: true,
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const DescriptionAlertDemo();
