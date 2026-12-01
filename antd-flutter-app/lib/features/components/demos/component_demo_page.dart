import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../../split/components_split_view.dart';
import '../overview/component_list_pane.dart';
import 'demo_registry.dart';

/// 组件 Demo 页：宽屏左列表 + 右详情，窄屏仅详情。
class ComponentDemoPage extends StatelessWidget {
  const ComponentDemoPage({super.key, required this.id, this.demo});

  final String id;
  final String? demo;

  @override
  Widget build(BuildContext context) {
    final AntdComponentDemo? component =
        antdComponentDemos.where((AntdComponentDemo item) => item.id == id)
            .firstOrNull;
    return ComponentsSplitView(
      list: ComponentListPane(selectedId: id),
      detail: _ComponentDetailStub(component: component, demo: demo),
    );
  }
}

class _ComponentDetailStub extends StatelessWidget {
  const _ComponentDetailStub({required this.component, this.demo});

  final AntdComponentDemo? component;
  final String? demo;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    if (component == null) {
      return const AntEmpty(description: '组件不存在');
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(theme.s(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            component!.title,
            style: TextStyle(
              fontSize: theme.font.fontSizeHeading1,
              fontWeight: FontWeight.w600,
              color: theme.colorText,
            ),
          ),
          SizedBox(height: theme.s(8)),
          Text(
            component!.description,
            style: TextStyle(
              fontSize: theme.font.fontSizeLG,
              color: theme.colorTextSecondary,
            ),
          ),
          SizedBox(height: theme.s(24)),
          Text(
            demo == null
                ? 'Demo 详情将在步骤 11 实现'
                : 'Demo「$demo」详情将在步骤 11 实现',
            style: TextStyle(color: theme.colorTextTertiary),
          ),
        ],
      ),
    );
  }
}
