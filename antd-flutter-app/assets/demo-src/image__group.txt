// @demo: group
// @title: 图片预览组
// @description: 多张图片共享预览。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return AntImagePreviewGroup(
    children: const <AntImage>[
      AntImage(
        src: 'https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg',
        width: 96,
        height: 96,
      ),
      AntImage(
        src: 'https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg',
        width: 96,
        height: 96,
      ),
    ],
  );
}
