// @demo: avatar
// @title: 带头像
// @description: 组合头像、标题与段落占位。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const SizedBox(
    width: double.infinity,
    child: AntSkeleton(
      loading: true,
      avatar: AntSkeletonAvatar(shape: AntSkeletonAvatarShape.circle),
      title: AntSkeletonTitle(),
      paragraph: AntSkeletonParagraph(rows: 3),
    ),
  );
}
