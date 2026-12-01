// @demo: footer
// @title: 自定义底部
// @description: 通过 footer 自定义底部按钮。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class FooterModalDemo extends StatefulWidget {
  const FooterModalDemo({super.key});

  @override
  State<FooterModalDemo> createState() => _FooterModalDemoState();
}

class _FooterModalDemoState extends State<FooterModalDemo> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AntButton(
          onTap: () => setState(() => _open = true),
          child: const Text('自定义底部'),
        ),
        AntModal(
          open: _open,
          title: '自定义底部',
          content: const Text('底部按钮完全由 footer 控制。'),
          footer: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                AntButton(
                  onTap: () => setState(() => _open = false),
                  child: const Text('稍后'),
                ),
                const SizedBox(width: 8),
                AntButton(
                  type: AntButtonType.primary,
                  onTap: () => setState(() => _open = false),
                  child: const Text('知道了'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const FooterModalDemo();
