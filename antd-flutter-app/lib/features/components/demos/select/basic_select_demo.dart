// @demo: basic
// @title: 基本用法
// @description: 基础单选选择器。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicSelectDemo extends StatelessWidget {
  const BasicSelectDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 240,
      child: AntSelect<String>(
        options: <String>['选项一', '选项二', '选项三'],
        labelOf: _label,
        placeholder: '请选择',
      ),
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const BasicSelectDemo();
