import 'package:material_ui/material_ui.dart';

import '../../../split/components_split_view.dart';
import 'component_list_pane.dart';

/// 组件总览：宽屏左列表 + 右占位，窄屏仅列表。
class ComponentsOverviewPage extends StatelessWidget {
  const ComponentsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComponentsSplitView(list: ComponentListPane());
  }
}
