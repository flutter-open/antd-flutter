// @demo: sider
// @title: 侧边布局
// @description: 左侧为侧边栏，右侧为顶部、内容与底部。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SiderLayoutDemo extends StatelessWidget {
  const SiderLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 240,
      child: AntLayout(
        sider: const AntLayoutSider(
          width: 120,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Sider', style: TextStyle(color: Colors.white)),
          ),
        ),
        header: const AntLayoutHeader(child: Text('Header')),
        content: const AntLayoutContent(
          padding: EdgeInsets.all(16),
          child: Text('Content'),
        ),
        footer: const AntLayoutFooter(child: Text('Footer')),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const SiderLayoutDemo();
