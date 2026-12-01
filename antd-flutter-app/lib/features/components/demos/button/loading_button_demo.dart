// @demo: loading
// @title: 加载状态
// @description: loading 展示进行中状态，disabled 禁用交互。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingButtonDemo extends StatelessWidget {
  const LoadingButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(12),
      wrap: true,
      children: <Widget>[
        AntButton(
          type: AntButtonType.primary,
          loading: true,
          onTap: () {},
          child: const Text('提交中'),
        ),
        AntButton(
          loading: true,
          onTap: () {},
          child: const Text('加载中'),
        ),
        AntButton(
          type: AntButtonType.primary,
          disabled: true,
          onTap: () {},
          child: const Text('禁用'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingButtonDemo();
