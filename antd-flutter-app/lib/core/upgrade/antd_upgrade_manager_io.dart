import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../constants/github_constants.dart';
import 'antd_release.dart';

/// 桌面/移动端升级中间件：Release 检查、平台资产匹配、下载与安装。
class AntdUpgradeManager {
  AntdUpgradeManager(this._dio);

  final Dio _dio;

  Future<AntdReleaseInfo> fetchLatestRelease() async {
    final Response<Map<String, dynamic>> response = await _dio
        .get<Map<String, dynamic>>(AntdGithubConstants.latestReleaseApi);
    return AntdReleaseInfo.fromJson(response.data ?? <String, dynamic>{});
  }

  bool isNewer({required String current, required String latest}) {
    final List<int> a = _parse(current);
    final List<int> b = _parse(latest);
    for (int i = 0; i < 3; i++) {
      if (b[i] != a[i]) {
        return b[i] > a[i];
      }
    }
    return false;
  }

  AntdReleaseAsset? matchPlatformAsset(List<AntdReleaseAsset> assets) {
    final String? suffix = switch (defaultTargetPlatform) {
      TargetPlatform.android => '-android.apk',
      TargetPlatform.macOS => '-macos.dmg',
      TargetPlatform.windows => '-windows.zip',
      TargetPlatform.linux => '-linux.tar.gz',
      _ => null,
    };
    if (suffix == null) {
      return null;
    }
    for (final AntdReleaseAsset asset in assets) {
      if (asset.name.endsWith(suffix)) {
        return asset;
      }
    }
    return null;
  }

  Future<String> downloadAsset(
    AntdReleaseAsset asset,
    void Function(int received, int total) onProgress,
  ) async {
    final dir = await getTemporaryDirectory();
    final String path = '${dir.path}/${asset.name}';
    await _dio.download(
      asset.downloadUrl,
      path,
      onReceiveProgress: onProgress,
    );
    return path;
  }

  Future<void> installPackage(String path) async {
    await OpenFilex.open(path);
  }

  List<int> _parse(String version) {
    final String clean = version.replaceFirst(RegExp(r'^v'), '');
    final List<String> parts = clean.split(RegExp(r'[.+-]'));
    return <int>[
      int.tryParse(parts.isNotEmpty ? parts[0] : '') ?? 0,
      int.tryParse(parts.length > 1 ? parts[1] : '') ?? 0,
      int.tryParse(parts.length > 2 ? parts[2] : '') ?? 0,
    ];
  }
}
