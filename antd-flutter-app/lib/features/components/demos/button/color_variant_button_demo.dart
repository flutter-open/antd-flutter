// @demo: color-variant
// @title: 颜色与变体
// @description: 同时设置 color 和 variant 属性，可以衍生出更多的变体按钮。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ColorVariantButtonDemo extends StatelessWidget {
  const ColorVariantButtonDemo({super.key});

  static const List<AntButtonVariant> _variants = <AntButtonVariant>[
    AntButtonVariant.solid,
    AntButtonVariant.outlined,
    AntButtonVariant.dashed,
    AntButtonVariant.filled,
    AntButtonVariant.text,
    AntButtonVariant.link,
  ];

  static const Map<AntButtonColor, String> _colors = <AntButtonColor, String>{
    AntButtonColor.normal: 'Default',
    AntButtonColor.primary: 'Primary',
    AntButtonColor.danger: 'Danger',
    AntButtonColor.purple: 'Purple',
    AntButtonColor.cyan: 'Cyan',
    AntButtonColor.green: 'Green',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (final MapEntry<AntButtonColor, String> color in _colors.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AntFlex(
              gap: const AntFlexGap.all(8),
              wrap: true,
              children: <Widget>[
                for (final AntButtonVariant variant in _variants)
                  AntButton(
                    color: color.key,
                    variant: variant,
                    size: AntButtonSize.small,
                    onTap: () {},
                    child: Text(_variantLabel(variant)),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  String _variantLabel(AntButtonVariant variant) => switch (variant) {
    AntButtonVariant.solid => 'Solid',
    AntButtonVariant.outlined => 'Outlined',
    AntButtonVariant.dashed => 'Dashed',
    AntButtonVariant.filled => 'Filled',
    AntButtonVariant.text => 'Text',
    AntButtonVariant.link => 'Link',
  };
}

Widget buildDemo(BuildContext context) => const ColorVariantButtonDemo();
