// @demo: button
// @title: 按钮样式
// @description: 设置 optionType 为 button 使用按钮样式。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ButtonRadioDemo extends StatelessWidget {
  const ButtonRadioDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntRadioGroup<String>(
      options: <String>['北京', '上海', '广州'],
      labelOf: _label,
      defaultValue: '上海',
      optionType: AntRadioGroupOptionType.button,
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const ButtonRadioDemo();
