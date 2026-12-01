/// GitHub Release 信息（升级检查的跨平台模型）。
class AntdReleaseInfo {
  const AntdReleaseInfo({
    required this.tagName,
    required this.name,
    required this.body,
    required this.assets,
    required this.htmlUrl,
  });

  final String tagName;
  final String name;
  final String body;
  final List<AntdReleaseAsset> assets;
  final String htmlUrl;

  factory AntdReleaseInfo.fromJson(Map<String, dynamic> json) {
    final List<dynamic> rawAssets =
        (json['assets'] as List<dynamic>?) ?? const <dynamic>[];
    return AntdReleaseInfo(
      tagName: (json['tag_name'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      body: (json['body'] as String?) ?? '',
      htmlUrl: (json['html_url'] as String?) ?? '',
      assets: rawAssets
          .whereType<Map<String, dynamic>>()
          .map(AntdReleaseAsset.fromJson)
          .toList(growable: false),
    );
  }
}

class AntdReleaseAsset {
  const AntdReleaseAsset({
    required this.name,
    required this.downloadUrl,
    required this.size,
  });

  final String name;
  final String downloadUrl;
  final int size;

  factory AntdReleaseAsset.fromJson(Map<String, dynamic> json) =>
      AntdReleaseAsset(
        name: (json['name'] as String?) ?? '',
        downloadUrl: (json['browser_download_url'] as String?) ?? '',
        size: (json['size'] as int?) ?? 0,
      );
}
