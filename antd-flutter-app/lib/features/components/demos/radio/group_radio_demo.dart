// @demo: group
// @title: 单选组
// @description: 通过 AntRadioGroup 管理一组选项。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GroupRadioDemo extends StatelessWidget {
  const GroupRadioDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntRadioGroup<String>(
      options: <String>['选项一', '选项二', '选项三'],
      labelOf: _label,
      defaultValue: '选项一',
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const GroupRadioDemo();
