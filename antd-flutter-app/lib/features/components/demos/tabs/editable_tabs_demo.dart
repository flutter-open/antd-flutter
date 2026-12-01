// @demo: editable
// @title: 可编辑页签
// @description: 使用 editableCard 类型动态增加与关闭页签。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class EditableTabsDemo extends StatefulWidget {
  const EditableTabsDemo({super.key});

  @override
  State<EditableTabsDemo> createState() => _EditableTabsDemoState();
}

class _EditableTabsDemoState extends State<EditableTabsDemo> {
  final List<String> _tabs = <String>['Tab 1', 'Tab 2'];
  String _active = 'Tab 1';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AntTabs<String>(
        type: AntTabsType.editableCard,
        items: _tabs,
        activeKey: _active,
        keyOf: (String item) => item,
        labelBuilder: (_, String item, _) => Text(item),
        childBuilder: (_, String item, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Content of $item'),
        ),
        onChange: (String key) => setState(() => _active = key),
        onEdit: (String? item, AntTabsEditAction action) {
          if (action == AntTabsEditAction.add) {
            final newTab = 'New Tab ${_tabs.length + 1}';
            setState(() {
              _tabs.add(newTab);
              _active = newTab;
            });
            return;
          }
          if (item == null || _tabs.length == 1) return;
          setState(() {
            _tabs.remove(item);
            if (_active == item) _active = _tabs.first;
          });
        },
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const EditableTabsDemo();
