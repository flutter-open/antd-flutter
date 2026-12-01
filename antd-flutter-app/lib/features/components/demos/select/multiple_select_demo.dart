// @demo: multiple
// @title: 多选
// @description: 设置 mode 为 multiple 支持多选。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class MultipleSelectDemo extends StatelessWidget {
  const MultipleSelectDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: AntSelect<String>(
        mode: AntSelectMode.multiple,
        options: <String>['设计', '研发', '测试', '运营'],
        labelOf: _label,
        defaultValues: <String>['设计', '研发'],
        placeholder: '请选择角色',
      ),
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const MultipleSelectDemo();
