// @demo: trigger
// @title: 触发方式
// @description: 通过 trigger 设置点击或悬浮触发。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class TriggerDropdownDemo extends StatelessWidget {
  const TriggerDropdownDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntDropdown(
      trigger: AntDropdownTrigger.click,
      items: <AntDropdownItem>[
        AntDropdownItem(key: '1', label: '编辑'),
        AntDropdownItem(key: '2', label: '复制'),
        AntDropdownItem(key: '3', label: '删除', danger: true),
      ],
      child: AntButton(child: Text('点击触发')),
    );
  }
}

Widget buildDemo(BuildContext context) => const TriggerDropdownDemo();
