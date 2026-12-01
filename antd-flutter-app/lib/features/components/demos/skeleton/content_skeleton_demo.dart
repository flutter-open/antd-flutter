// @demo: content
// @title: 加载切换
// @description: loading 为 false 时展示实际内容。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class ContentSkeletonDemo extends StatelessWidget {
  const ContentSkeletonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AntSkeleton(loading: false, child: Text('内容加载完成，骨架屏已隐藏。'));
  }
}

Widget buildDemo(BuildContext context) => const ContentSkeletonDemo();
