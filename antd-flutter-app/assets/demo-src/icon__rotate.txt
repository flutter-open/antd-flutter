// @demo: rotate
// @title: 旋转角度
// @description: 通过 Transform.rotate 为图标设置固定旋转角度。
// @order: 30
import 'dart:math' as math;

import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class RotateIconDemo extends StatelessWidget {
  const RotateIconDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntFlex(
      gap: const AntFlexGap.all(24),
      wrap: true,
      children: <Widget>[
        for (final double degree in <double>[0, 90, 180, 270])
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Transform.rotate(
                angle: degree * math.pi / 180,
                child: AntdIcon(
                  AntIcons.arrowUpOutlined,
                  size: 24,
                  color: theme.colorPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${degree.toInt()}°',
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorTextTertiary,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const RotateIconDemo();
