// @demo: search
// @title: 可搜索与清除
// @description: 开启 showSearch 与 allowClear。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SearchSelectDemo extends StatelessWidget {
  const SearchSelectDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 240,
      child: AntSelect<String>(
        options: <String>['Apple', 'Banana', 'Orange', 'Watermelon'],
        labelOf: _label,
        showSearch: true,
        allowClear: true,
        placeholder: '搜索选项',
      ),
    );
  }

  static String _label(String item) => item;
}

Widget buildDemo(BuildContext context) => const SearchSelectDemo();
