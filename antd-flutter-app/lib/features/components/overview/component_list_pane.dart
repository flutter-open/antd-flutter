import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/router/app_navigator.dart';
import '../demos/demo_registry.dart';
import 'component_list_provider.dart';

/// 组件列表左栏：搜索、分类、选中态与计数。
class ComponentListPane extends ConsumerStatefulWidget {
  const ComponentListPane({super.key, this.selectedId});

  final String? selectedId;

  @override
  ConsumerState<ComponentListPane> createState() => _ComponentListPaneState();
}

class _ComponentListPaneState extends ConsumerState<ComponentListPane> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController(
      initialScrollOffset: ref.read(componentListOffsetProvider),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final String query = ref.watch(componentSearchQueryProvider).trim();
    final String lowerQuery = query.toLowerCase();

    final List<AntdComponentDemo> matched = antdComponentDemos.where((
      AntdComponentDemo component,
    ) {
      if (lowerQuery.isEmpty) {
        return true;
      }
      return component.title.toLowerCase().contains(lowerQuery) ||
          component.id.toLowerCase().contains(lowerQuery) ||
          component.category.toLowerCase().contains(lowerQuery);
    }).toList();

    final Map<String, List<AntdComponentDemo>> grouped =
        <String, List<AntdComponentDemo>>{};
    for (final AntdComponentDemo component in matched) {
      grouped.putIfAbsent(component.category, () => <AntdComponentDemo>[])
          .add(component);
    }
    final List<String> categories = grouped.keys.toList()
      ..sort((String a, String b) {
        final int orderA = grouped[a]!.first.order;
        final int orderB = grouped[b]!.first.order;
        if (orderA != orderB) {
          return orderA.compareTo(orderB);
        }
        return a.compareTo(b);
      });

    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification notification) {
        if (notification.depth == 0 &&
            notification is ScrollUpdateNotification &&
            notification.metrics.hasContentDimensions) {
          ref
              .read(componentListOffsetProvider.notifier)
              .save(notification.metrics.pixels);
        }
        return false;
      },
      child: ListView(
        controller: _controller,
        padding: EdgeInsets.all(theme.s(16)),
        children: <Widget>[
          AntSearchBar(
            value: query,
            placeholder: l10n.componentsSearchHint,
            onChange: (String value) {
              ref
                  .read(componentSearchQueryProvider.notifier)
                  .setQuery(value);
            },
            onClear: () {
              ref.read(componentSearchQueryProvider.notifier).setQuery('');
            },
          ),
          SizedBox(height: theme.s(12)),
          Text(
            l10n.componentsTotal(matched.length),
            style: TextStyle(
              color: theme.colorTextTertiary,
              fontSize: theme.font.fontSizeSM,
            ),
          ),
          SizedBox(height: theme.s(12)),
          if (matched.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: theme.s(24)),
              child: AntEmpty(description: l10n.componentsEmpty),
            )
          else
            AntCollapse<String>(
              items: categories,
              keyOf: (String category) => category,
              defaultActiveKey: categories,
              bordered: false,
              size: AntCollapseSize.small,
              labelBuilder: (
                BuildContext context,
                String category,
                int index,
              ) {
                return Text(
                  category,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeSM,
                    fontWeight: FontWeight.w600,
                    color: theme.colorTextSecondary,
                  ),
                );
              },
              childBuilder: (
                BuildContext context,
                String category,
                int index,
              ) {
                final List<AntdComponentDemo> items = grouped[category]!;
                return AntList<AntdComponentDemo>(
                  items: items,
                  split: false,
                  size: AntListSize.small,
                  keyOf: (AntdComponentDemo item) => item.id,
                  itemBuilder: (
                    BuildContext context,
                    AntdComponentDemo item,
                    int index,
                  ) {
                    final bool selected = item.id == widget.selectedId;
                    return AntListItem(
                      onTap: () => AntdNavigator.goComponentDetail(
                        context,
                        item.id,
                      ),
                      content: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: EdgeInsets.symmetric(
                          horizontal: theme.s(10),
                          vertical: theme.s(8),
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? theme.colorPrimaryBg
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(theme.borderRadiusSM),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: theme.font.fontSize,
                                  fontWeight: selected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: selected
                                      ? theme.colorPrimary
                                      : theme.colorText,
                                ),
                              ),
                            ),
                            Text(
                              '${item.showcases.length}',
                              style: TextStyle(
                                fontSize: theme.font.fontSizeSM,
                                color: theme.colorTextTertiary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
        ],
      ),
    );
  }
}
