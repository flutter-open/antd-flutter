import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

/// 组件页通用分栏：宽屏左列表 + 右详情；窄屏按路由只显示一栏。
class ComponentsSplitView extends StatelessWidget {
  const ComponentsSplitView({super.key, required this.list, this.detail});

  final Widget list;
  final Widget? detail;

  @override
  Widget build(BuildContext context) {
    final data = AntResponsive.of(context);
    final isWide = AntBreakpoints.isUp(context, AntBreakpoint.xl);
    final foldableNarrow = data.foldState == AntFoldState.folded ||
        data.foldState == AntFoldState.halfOpened;

    if (!isWide || foldableNarrow) {
      return detail ?? list;
    }

    return AntSplitter(
      layout: AntSplitterLayout.horizontal,
      children: [
        AntSplitterPanel(
          defaultSize: 320,
          min: 240,
          max: 480,
          resizable: true,
          child: list,
        ),
        AntSplitterPanel(
          child: detail ?? const ComponentDetailPlaceholder(),
        ),
      ],
    );
  }
}

/// 宽屏右栏占位：未选择组件时显示。
class ComponentDetailPlaceholder extends StatelessWidget {
  const ComponentDetailPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('请选择组件'));
  }
}
