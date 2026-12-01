// @demo: linear-gradient
// @title: 渐变按钮
// @description: 自定义为渐变背景按钮。
// @order: 120
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class GradientButtonDemo extends StatelessWidget {
  const GradientButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntFlex(
      gap: const AntFlexGap.all(8),
      wrap: true,
      children: <Widget>[
        _GradientButton(
          colors: <Color>[theme.colorPrimary, theme.colorSuccess],
          child: const Text('Gradient Button'),
        ),
        _GradientButton(
          colors: <Color>[theme.colorError, theme.colorWarning],
          child: const Text('Button'),
        ),
      ],
    );
  }
}

class _GradientButton extends StatefulWidget {
  const _GradientButton({required this.colors, required this.child});

  final List<Color> colors;
  final Widget child;

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(theme.borderRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: EdgeInsets.symmetric(
            horizontal: theme.s(4),
            vertical: theme.controlHeight / 2 - theme.font.fontSize / 2 - 1,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: widget.colors),
            borderRadius: BorderRadius.circular(theme.borderRadius),
            boxShadow: _hovered
                ? <BoxShadow>[
                    BoxShadow(
                      color: widget.colors.first.withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: DefaultTextStyle.merge(
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            child: IconTheme.merge(
              data: const IconThemeData(color: Colors.white),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const GradientButtonDemo();
