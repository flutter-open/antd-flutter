// @demo: basic
// @title: 基本用法
// @description: 悬浮或点击触发下拉菜单。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicDropdownDemo extends StatelessWidget {
  const BasicDropdownDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntDropdown(
      items: const <AntDropdownItem>[
        AntDropdownItem(key: '1', label: '菜单项一'),
        AntDropdownItem(key: '2', label: '菜单项二'),
        AntDropdownItem(key: '3', label: '菜单项三'),
        AntDropdownItem(key: 'divider', type: AntDropdownItemType.divider),
        AntDropdownItem(key: '4', label: '危险操作', danger: true),
      ],
      child: const AntButton(child: Text('下拉菜单')),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicDropdownDemo();
