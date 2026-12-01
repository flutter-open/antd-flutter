/// Demo 资产与注册表生成器。
///
/// 唯一事实源：`lib/features/components/demos/<组件>/*.dart`。
/// 生成物：`demo_registry.generated.dart` 与 `assets/demo-src/<组件>__<demo>.txt`。
///
/// 用法：
///   dart run tool/gen_demos.dart
///   dart run tool/gen_demos.dart --check

library;

import 'dart:convert';
import 'dart:io';

const String demosDir = 'lib/features/components/demos';
const String registryPath = '$demosDir/demo_registry.generated.dart';
const String assetsRoot = 'assets/demo-src';
const String apiDocsDir = 'api_docs';

const Set<String> _ignoredFiles = <String>{
  'demo_models.dart',
  'demo_registry.dart',
  'demo_registry.generated.dart',
  'manifest.json',
  'component_demo_page.dart',
};

final RegExp _metaPattern = RegExp(r'^//\s*@(\w+):\s*(.*)$');
final RegExp _kebabPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
final RegExp _buildDemoPattern = RegExp(
  r'Widget\s+buildDemo\s*\(\s*BuildContext\s+\w+\s*\)',
);

class _DemoSpec {
  _DemoSpec({
    required this.componentId,
    required this.fileName,
    required this.demo,
    required this.title,
    required this.description,
    required this.order,
    required this.source,
  });

  final String componentId;
  final String fileName;
  final String demo;
  final String title;
  final String description;
  final int order;
  final String source;

  String get assetPath => '$assetsRoot/${componentId}__$demo.txt';
}

class _ComponentMeta {
  const _ComponentMeta({
    required this.title,
    required this.category,
    required this.order,
    required this.description,
    this.subtitle = '',
    this.whenToUse = const <String>[],
  });

  final String title;
  final String subtitle;
  final String category;
  final int order;
  final String description;
  final List<String> whenToUse;
}

void main(List<String> args) {
  final bool check = args.contains('--check');
  final List<String> errors = <String>[];
  final List<_DemoSpec> demos = _collectDemos(errors);
  final Map<String, _ComponentMeta> manifest = _readManifest(errors);

  if (errors.isNotEmpty) {
    _fail(errors);
  }

  final Map<String, String> expected = _buildExpected(demos, manifest, errors);
  if (errors.isNotEmpty) {
    _fail(errors);
  }

  if (check) {
    final List<String> diffs = _check(expected);
    if (diffs.isNotEmpty) {
      stderr.writeln('[失败] 生成物与源码不一致：');
      for (final String diff in diffs) {
        stderr.writeln('  - $diff');
      }
      stderr.writeln('[提示] 请执行 ./scripts/sync_demos.sh 后提交生成物。');
      exitCode = 1;
      return;
    }
    stdout.writeln(
      '[OK] 校验通过：${_componentIds(demos).length} 个组件，'
      '${demos.length} 个 Demo。',
    );
    return;
  }

  _write(expected, demos);
  stdout.writeln(
    '[成功] 生成完成：${_componentIds(demos).length} 个组件，'
    '${demos.length} 个 Demo，${expected.length - 1} 个源码资产。',
  );
}

List<_DemoSpec> _collectDemos(List<String> errors) {
  final Directory root = Directory(demosDir);
  if (!root.existsSync()) {
    errors.add('目录不存在：$demosDir');
    return <_DemoSpec>[];
  }

  final List<_DemoSpec> demos = <_DemoSpec>[];
  final Map<String, Set<String>> seen = <String, Set<String>>{};

  final List<File> files =
      root
          .listSync(recursive: true)
          .whereType<File>()
          .where((File file) => file.path.endsWith('.dart'))
          .where((File file) => !_ignoredFiles.contains(_baseName(file.path)))
          .toList()
        ..sort((File a, File b) => a.path.compareTo(b.path));

  for (final File file in files) {
    final String relative = _relative(file.path).substring('$demosDir/'.length);
    final List<String> segments = relative.split('/');
    if (segments.length < 2) {
      continue;
    }
    final String componentId = segments.first;
    final String source = file.readAsStringSync();
    final Map<String, String> meta = _parseMeta(source);

    final String? demo = meta['demo'];
    final String? title = meta['title'];
    final String? description = meta['description'];
    final String? orderRaw = meta['order'];

    if (demo == null || demo.isEmpty) {
      errors.add('$relative：缺少 @demo');
      continue;
    }
    if (title == null || title.isEmpty) {
      errors.add('$relative：缺少 @title');
      continue;
    }
    if (description == null || description.isEmpty) {
      errors.add('$relative：缺少 @description');
      continue;
    }
    if (!_kebabPattern.hasMatch(demo)) {
      errors.add('$relative：@demo "$demo" 不是 kebab-case');
      continue;
    }
    if (componentId.contains('.') || !_kebabPattern.hasMatch(componentId)) {
      errors.add('$relative：组件目录 "$componentId" 不是 kebab-case');
      continue;
    }

    final int order = orderRaw == null ? 0 : (int.tryParse(orderRaw) ?? 0);
    if (!_buildDemoPattern.hasMatch(source)) {
      errors.add('$relative：缺少顶层 `Widget buildDemo(BuildContext context)`');
      continue;
    }

    final Set<String> componentSeen = seen.putIfAbsent(
      componentId,
      () => <String>{},
    );
    if (!componentSeen.add(demo)) {
      errors.add('$relative：组件 $componentId 内 @demo "$demo" 重复');
      continue;
    }

    demos.add(
      _DemoSpec(
        componentId: componentId,
        fileName: segments.sublist(1).join('/'),
        demo: demo,
        title: title,
        description: description,
        order: order,
        source: source,
      ),
    );
  }

  return demos;
}

Map<String, String> _parseMeta(String source) {
  final Map<String, String> meta = <String, String>{};
  for (final String line in const LineSplitter().convert(source).take(60)) {
    final RegExpMatch? match = _metaPattern.firstMatch(line.trim());
    if (match != null) {
      meta[match.group(1)!] = match.group(2)!.trim();
    }
  }
  return meta;
}

Map<String, _ComponentMeta> _readManifest(List<String> errors) {
  final File file = File('$demosDir/manifest.json');
  if (!file.existsSync()) {
    return <String, _ComponentMeta>{};
  }
  try {
    final Object? decoded = jsonDecode(file.readAsStringSync());
    if (decoded is! Map<String, dynamic>) {
      errors.add('$demosDir/manifest.json：顶层必须是对象');
      return <String, _ComponentMeta>{};
    }
    final Map<String, _ComponentMeta> result = <String, _ComponentMeta>{};
    decoded.forEach((String key, Object? value) {
      if (value is! Map<String, dynamic>) {
        errors.add('$demosDir/manifest.json：$key 必须是对象');
        return;
      }
      result[key] = _ComponentMeta(
        title: (value['title'] as String?) ?? key,
        subtitle: (value['subtitle'] as String?) ?? '',
        category: (value['category'] as String?) ?? '其他',
        order: (value['order'] as num?)?.toInt() ?? 100,
        description: (value['description'] as String?) ?? '',
        whenToUse: ((value['whenToUse'] as List<dynamic>?) ?? <dynamic>[])
            .map((dynamic item) => item.toString())
            .toList(),
      );
    });
    return result;
  } on FormatException catch (error) {
    errors.add('$demosDir/manifest.json：JSON 解析失败（${error.message}）');
    return <String, _ComponentMeta>{};
  }
}

Map<String, String> _buildExpected(
  List<_DemoSpec> demos,
  Map<String, _ComponentMeta> manifest,
  List<String> errors,
) {
  final Map<String, String> result = <String, String>{};
  final Map<String, List<_DemoSpec>> grouped = <String, List<_DemoSpec>>{};
  for (final _DemoSpec demo in demos) {
    grouped.putIfAbsent(demo.componentId, () => <_DemoSpec>[]).add(demo);
  }

  final List<String> componentIds = grouped.keys.toList()
    ..sort((String a, String b) {
      final int orderA = manifest[a]?.order ?? 100;
      final int orderB = manifest[b]?.order ?? 100;
      if (orderA != orderB) {
        return orderA.compareTo(orderB);
      }
      return a.compareTo(b);
    });

  final StringBuffer imports = StringBuffer();
  final StringBuffer registry = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT EDIT.')
    ..writeln('// 执行 `./scripts/sync_demos.sh` 重新生成。')
    ..writeln()
    ..writeln("import 'demo_models.dart';")
    ..writeln();

  final StringBuffer body = StringBuffer()
    ..writeln(
      'final List<AntdComponentDemo> antdComponentDemos = '
      '<AntdComponentDemo>[',
    );

  for (final String componentId in componentIds) {
    final List<_DemoSpec> componentDemos = grouped[componentId]!
      ..sort((_DemoSpec a, _DemoSpec b) {
        if (a.order != b.order) {
          return a.order.compareTo(b.order);
        }
        return a.demo.compareTo(b.demo);
      });
    final _ComponentMeta meta =
        manifest[componentId] ??
        _ComponentMeta(
          title: _titleCase(componentId),
          category: '其他',
          order: 100,
          description: '',
          subtitle: '',
          whenToUse: const <String>[],
        );

    for (final _DemoSpec demo in componentDemos) {
      imports.writeln(
        "import '$componentId/${demo.fileName}' as "
        '${_importAlias(demo)};',
      );
      result[demo.assetPath] = demo.source;
    }

    final List<Map<String, dynamic>> apiDocs = _readApiDocs(
      componentId,
      errors,
    );
    body
      ..writeln('  AntdComponentDemo(')
      ..writeln("    id: ${_str(componentId)},")
      ..writeln('    title: ${_str(meta.title)},')
      ..writeln('    subtitle: ${_str(meta.subtitle)},')
      ..writeln('    category: ${_str(meta.category)},')
      ..writeln('    order: ${meta.order},')
      ..writeln('    description: ${_str(meta.description)},')
      ..writeln('    whenToUse: <String>[');
    for (final String item in meta.whenToUse) {
      body.writeln('      ${_str(item)},');
    }
    body
      ..writeln('    ],')
      ..writeln('    showcases: <AntdDemoShowcase>[');

    for (final _DemoSpec demo in componentDemos) {
      body
        ..writeln('      AntdDemoShowcase(')
        ..writeln('        name: ${_str(demo.demo)},')
        ..writeln('        title: ${_str(demo.title)},')
        ..writeln('        description: ${_str(demo.description)},')
        ..writeln(
          '        assetPath: AntdDemoAssets.pathFor('
          '${_str(componentId)}, ${_str(demo.demo)}),',
        )
        ..writeln('        builder: ${_importAlias(demo)}.buildDemo,')
        ..writeln('      ),');
    }

    body
      ..writeln('    ],')
      ..writeln('    apiDocs: <AntdApiDocEntry>[');
    for (final Map<String, dynamic> entry in apiDocs) {
      body
        ..writeln('      AntdApiDocEntry(')
        ..writeln(
          '        property: ${_str(entry['property'] as String? ?? '')},',
        )
        ..writeln(
          '        type: ${_str(entry['type'] as String? ?? '')},',
        )
        ..writeln(
          '        defaultValue: ${_strOrNull(entry['default'] as String?)},',
        )
        ..writeln(
          '        description: ${_strOrNull(entry['description'] as String?)},',
        )
        ..writeln(
          '        version: ${_strOrNull(entry['version'] as String?)},',
        )
        ..writeln('      ),');
    }
    body
      ..writeln('    ],')
      ..writeln('  ),');
  }

  body.writeln('];');

  result[registryPath] = _formatDart('${registry.toString()}$imports\n$body');
  return result;
}

List<Map<String, dynamic>> _readApiDocs(
  String componentId,
  List<String> errors,
) {
  final File file = File('$apiDocsDir/$componentId.json');
  if (!file.existsSync()) {
    return const <Map<String, dynamic>>[];
  }
  try {
    final Object? decoded = jsonDecode(file.readAsStringSync());
    if (decoded is! List) {
      errors.add('$apiDocsDir/$componentId.json：顶层必须是数组');
      return const <Map<String, dynamic>>[];
    }
    return decoded.cast<Map<String, dynamic>>();
  } on FormatException catch (error) {
    errors.add('$apiDocsDir/$componentId.json：JSON 解析失败（${error.message}）');
    return const <Map<String, dynamic>>[];
  }
}

void _write(Map<String, String> expected, List<_DemoSpec> demos) {
  expected.forEach((String path, String content) {
    final File file = File(path);
    file.parent.createSync(recursive: true);
    if (!file.existsSync() || file.readAsStringSync() != content) {
      file.writeAsStringSync(content);
      stdout.writeln('[写入] $path');
    }
  });

  final Set<String> expectedPaths = expected.keys.toSet();
  final Directory assets = Directory(assetsRoot);
  if (assets.existsSync()) {
    for (final FileSystemEntity entity in assets.listSync(recursive: true)) {
      if (entity is File && !expectedPaths.contains(_relative(entity.path))) {
        entity.deleteSync();
        stdout.writeln('[删除] ${_relative(entity.path)}');
      }
    }
    _removeEmptyDirs(assets);
  }
}

List<String> _check(Map<String, String> expected) {
  final List<String> diffs = <String>[];
  expected.forEach((String path, String content) {
    final File file = File(path);
    if (!file.existsSync()) {
      diffs.add('$path：缺失');
      return;
    }
    if (file.readAsStringSync() != content) {
      diffs.add('$path：内容与源码不一致');
    }
  });

  final Directory assets = Directory(assetsRoot);
  if (assets.existsSync()) {
    for (final FileSystemEntity entity in assets.listSync(recursive: true)) {
      if (entity is File && !expected.containsKey(_relative(entity.path))) {
        diffs.add('${_relative(entity.path)}：源码已删除但资产仍存在');
      }
    }
  }
  return diffs;
}

void _removeEmptyDirs(Directory directory) {
  final List<FileSystemEntity> children = directory.listSync();
  for (final FileSystemEntity child in children) {
    if (child is Directory) {
      _removeEmptyDirs(child);
    }
  }
  if (directory.path != assetsRoot && directory.listSync().isEmpty) {
    directory.deleteSync();
  }
}

String _formatDart(String content) {
  final Directory temp = Directory.systemTemp.createTempSync('antd_gen_');
  try {
    final File file = File('${temp.path}/registry.dart');
    file.writeAsStringSync(content);
    final ProcessResult result = Process.runSync('dart', <String>[
      'format',
      file.path,
    ]);
    if (result.exitCode != 0) {
      throw StateError('dart format 失败：${result.stderr}');
    }
    return file.readAsStringSync();
  } finally {
    temp.deleteSync(recursive: true);
  }
}

List<String> _componentIds(List<_DemoSpec> demos) =>
    demos.map((_DemoSpec demo) => demo.componentId).toSet().toList();

String _importAlias(_DemoSpec demo) =>
    'demo_${demo.componentId.replaceAll('-', '_')}_'
    '${demo.demo.replaceAll('-', '_')}';

String _baseName(String path) => path.split(Platform.pathSeparator).last;

String _relative(String path) =>
    path.replaceAll('\\', '/').replaceFirst(RegExp('^\\./'), '');

String _titleCase(String value) => value
    .split('-')
    .map(
      (String part) =>
          part.isEmpty ? part : '${part[0].toUpperCase()}${part.substring(1)}',
    )
    .join(' ');

String _str(String value) => "'${_escape(value)}'";

String _strOrNull(String? value) => value == null ? 'null' : _str(value);

String _escape(String value) => value
    .replaceAll('\\', '\\\\')
    .replaceAll("'", "\\'")
    .replaceAll('\n', '\\n')
    .replaceAll('\r', '');

Never _fail(List<String> errors) {
  stderr.writeln('[失败] Demo 校验未通过：');
  for (final String error in errors) {
    stderr.writeln('  - $error');
  }
  exit(1);
}
