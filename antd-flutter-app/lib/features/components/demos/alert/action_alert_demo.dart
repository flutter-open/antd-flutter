// @demo: action
// @title: 操作
// @description: 通过 action 添加操作按钮，closable 支持关闭。
// @order: 40
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ActionAlertDemo extends StatelessWidget {
  const ActionAlertDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntAlert(
      message: '检测到新版本',
      description: '新版本包含性能优化与缺陷修复。',
      type: AntAlertType.info,
      showIcon: true,
      closable: true,
      action: AntButton(
        size: AntButtonSize.small,
        type: AntButtonType.primary,
        onTap: () {},
        child: const Text('立即更新'),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const ActionAlertDemo();
