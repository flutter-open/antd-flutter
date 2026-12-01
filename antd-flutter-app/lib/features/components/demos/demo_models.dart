import 'package:material_ui/material_ui.dart';

/// 组件文档中的一行 API 说明。
class AntdApiDocEntry {
  const AntdApiDocEntry({
    required this.property,
    required this.type,
    this.defaultValue,
    this.description,
    this.version,
  });

  final String property;
  final String type;
  final String? defaultValue;
  final String? description;

  /// 引入版本，例如 `5.21.0`。
  final String? version;
}

/// 一个 Demo 的展示信息与源码入口。
class AntdDemoShowcase {
  const AntdDemoShowcase({
    required this.name,
    required this.title,
    required this.description,
    required this.assetPath,
    required this.builder,
  });

  /// 深链接标识，kebab-case。
  final String name;
  final String title;
  final String description;

  /// `assets/demo-src/<组件>__<demo>.txt`（Flutter 资源目录不递归，故扁平存放）。
  final String assetPath;

  /// 固定入口 `buildDemo`，由生成器注入。
  final Widget Function(BuildContext context) builder;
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
    this.subtitle = '',
    this.whenToUse = const <String>[],
    this.apiDocs = const <AntdApiDocEntry>[],
  });

  final String id;
  final String title;

  /// 中文名称，例如「按钮」。
  final String subtitle;
  final String category;
  final int order;
  final String description;

  /// 文档「何时使用」条目，来自 manifest。
  final List<String> whenToUse;
  final List<AntdDemoShowcase> showcases;
  final List<AntdApiDocEntry> apiDocs;
}

/// Demo 源码资产路径约定。
abstract final class AntdDemoAssets {
  static String pathFor(String componentId, String demoName) =>
      'assets/demo-src/${componentId}__$demoName.txt';
}
