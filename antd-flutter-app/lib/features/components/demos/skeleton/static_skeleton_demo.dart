// @demo: static
// @title: 静态骨架
// @description: 关闭闪烁动画，适用于弱动效场景。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: double.infinity,
    child: AntSkeleton(
      loading: true,
      active: false,
      title: AntSkeletonTitle(),
      paragraph: AntSkeletonParagraph(rows: 2),
    ),
  );
}
