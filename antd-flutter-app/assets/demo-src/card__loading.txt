// @demo: loading
// @title: 加载中
// @description: 设置 loading 展示骨架占位，数据返回后自动切换。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingCardDemo extends StatelessWidget {
  const LoadingCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: <Widget>[
        Expanded(child: AntCard(loading: true, child: Text('内容'))),
        SizedBox(width: 16),
        Expanded(
          child: AntCard(title: Text('卡片标题'), child: Text('内容加载完成后的展示。')),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingCardDemo();
