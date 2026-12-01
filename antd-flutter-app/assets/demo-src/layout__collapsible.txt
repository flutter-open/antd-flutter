// @demo: collapsible
// @title: 可折叠侧边栏
// @description: 设置 collapsible 后侧边栏底部出现折叠触发器。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class CollapsibleLayoutDemo extends StatelessWidget {
  const CollapsibleLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 240,
      child: AntLayout(
        sider: const AntLayoutSider(
          width: 160,
          collapsible: true,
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
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const CollapsibleLayoutDemo();
