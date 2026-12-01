// @demo: type
// @title: 类型与形状
// @description: 支持默认与主色类型，以及圆形与方形。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      AntFloatButton(
        type: AntFloatButtonType.primary,
        icon: const AntdIcon(AntIcons.plusOutlined),
        onClick: () {},
      ),
      const SizedBox(width: 16),
      AntFloatButton(
        shape: AntFloatButtonShape.square,
        type: AntFloatButtonType.primary,
        icon: const AntdIcon(AntIcons.settingOutlined),
        onClick: () {},
      ),
    ],
  );
}
