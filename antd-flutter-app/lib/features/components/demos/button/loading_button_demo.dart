// @demo: loading
// @title: 加载中状态
// @description: 添加 loading 属性即可让按钮处于加载状态，loading.icon 可以自定义加载图标，最后三个按钮演示点击后进入加载状态。
// @order: 60
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingButtonDemo extends StatefulWidget {
  const LoadingButtonDemo({super.key});

  @override
  State<LoadingButtonDemo> createState() => _LoadingButtonDemoState();
}

class _LoadingButtonDemoState extends State<LoadingButtonDemo> {
  bool _loading = false;
  bool _iconLoading = false;
  bool _replaceLoading = false;

  Future<void> _run(void Function(bool) setLoading) async {
    setLoading(true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) {
      setLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        const AntButton(
          type: AntButtonType.primary,
          loading: true,
          child: Text('Loading'),
        ),
        const AntButton(loading: true, child: Text('Loading')),
        const AntButton(
          type: AntButtonType.dashed,
          loading: true,
          child: Text('Loading'),
        ),
        AntButton(
          type: AntButtonType.primary,
          loading: true,
          icon: const AntdIcon(AntIcons.loadingOutlined),
          child: const Text('Loading Icon'),
        ),
        AntButton(
          type: AntButtonType.primary,
          loading: _loading,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () => _run((bool value) => setState(() => _loading = value)),
          child: const Text('Icon Start'),
        ),
        AntButton(
          type: AntButtonType.primary,
          loading: _iconLoading,
          iconPlacement: AntButtonIconPlacement.end,
          icon: const AntdIcon(AntIcons.searchOutlined),
          onTap: () =>
              _run((bool value) => setState(() => _iconLoading = value)),
          child: const Text('Icon End'),
        ),
        AntButton(
          type: AntButtonType.primary,
          loading: _replaceLoading,
          icon: const AntdIcon(AntIcons.poweroffOutlined),
          onTap: () =>
              _run((bool value) => setState(() => _replaceLoading = value)),
          child: const Text('Icon Replace'),
        ),
        const AntButton(
          type: AntButtonType.primary,
          loading: true,
          icon: AntdIcon(AntIcons.loadingOutlined),
          child: Text('Loading Icon'),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingButtonDemo();
