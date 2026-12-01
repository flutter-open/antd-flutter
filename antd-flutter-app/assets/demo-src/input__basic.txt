// @demo: basic
// @title: 基本用法
// @description: 带前缀图标与清除按钮的输入框。
// @order: 10
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BasicInputDemo extends StatelessWidget {
  const BasicInputDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: AntInput(
        placeholder: '请输入内容',
        prefix: AntdIcon(AntIcons.searchOutlined),
        allowClear: true,
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const BasicInputDemo();
