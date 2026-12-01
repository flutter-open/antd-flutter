// @demo: presets
// @title: 预设颜色
// @description: 通过 presets 提供常用色板。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntColorPicker(
    defaultValue: '#52c41a',
    presets: <AntColorPreset>[
      AntColorPreset(
        label: '品牌色',
        colors: <String>['#1677ff', '#52c41a', '#faad14', '#ff4d4f'],
      ),
    ],
  );
}
