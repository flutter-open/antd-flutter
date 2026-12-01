import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'component_list_provider.g.dart';

/// 组件列表搜索词，跨路由保留。
@Riverpod(keepAlive: true)
class ComponentSearchQuery extends _$ComponentSearchQuery {
  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

/// 组件列表滚动偏移，跨路由保留。
@Riverpod(keepAlive: true)
class ComponentListOffset extends _$ComponentListOffset {
  @override
  double build() => 0;

  void save(double offset) => state = offset;
}
