// @demo: spin
// @title: 旋转
// @description: 通过 RotationTransition 让图标持续旋转，常用于加载状态。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SpinIconDemo extends StatefulWidget {
  const SpinIconDemo({super.key});

  @override
  State<SpinIconDemo> createState() => _SpinIconDemoState();
}

class _SpinIconDemoState extends State<SpinIconDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntFlex(
      gap: const AntFlexGap.all(24),
      wrap: true,
      children: <Widget>[
        RotationTransition(
          turns: _controller,
          child: AntdIcon(
            AntIcons.loadingOutlined,
            size: 24,
            color: theme.colorPrimary,
          ),
        ),
        RotationTransition(
          turns: _controller,
          child: AntdIcon(
            AntIcons.syncOutlined,
            size: 32,
            color: theme.colorTextSecondary,
          ),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const SpinIconDemo();
