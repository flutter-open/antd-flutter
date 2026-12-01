// @demo: group
// @title: 复选框组
// @description: 通过 AntCheckboxGroup 管理一组选项。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GroupCheckboxDemo extends StatelessWidget {
  const GroupCheckboxDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntCheckboxGroup<String>(
      options: <String>['苹果', '香蕉', '橙子'],
      labelOf: _label,
      defaultValue: <String>['苹果'],
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const GroupCheckboxDemo();
