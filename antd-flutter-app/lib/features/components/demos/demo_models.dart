import 'package:material_ui/material_ui.dart';

/// 组件文档中的一行 API 说明。
class AntdApiDocEntry {
  const AntdApiDocEntry({
    required this.property,
    required this.type,
    this.defaultValue,
    this.description,
  });

  final String property;
  final String type;
  final String? defaultValue;
  final String? description;
}

/// 一个 Demo 的展示信息与源码入口。
class AntdDemoShowcase {
  const AntdDemoShowcase({
    required this.name,
    required this.title,
    required this.description,
    required this.assetPath,
    required this.builder,
    this.apiDocs = const <AntdApiDocEntry>[],
  });

  /// 深链接标识，kebab-case。
  final String name;
  final String title;
  final String description;

  /// `assets/demo-src/<组件>__<demo>.txt`（Flutter 资源目录不递归，故扁平存放）。
  final String assetPath;

  /// 固定入口 `buildDemo`，由生成器注入。
  final Widget Function(BuildContext context) builder;

  final List<AntdApiDocEntry> apiDocs;
}

/// 一个组件的文档数据。
class AntdComponentDemo {
  const AntdComponentDemo({
    required this.id,
    required this.title,
    required this.category,
    required this.order,
    required this.showcases,
    this.description = '',
  });

  final String id;
  final String title;
  final String category;
  final int order;
  final String description;
  final List<AntdDemoShowcase> showcases;
}

/// Demo 源码资产路径约定。
abstract final class AntdDemoAssets {
  static String pathFor(String componentId, String demoName) =>
      'assets/demo-src/${componentId}__$demoName.txt';
}
