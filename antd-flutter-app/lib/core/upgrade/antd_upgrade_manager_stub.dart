import 'antd_release.dart';

/// Web 空实现：升级能力不适用于 Web，UI 侧也不会渲染入口。
class AntdUpgradeManager {
  AntdUpgradeManager(Object? dio);

  Future<AntdReleaseInfo> fetchLatestRelease() =>
      Future<AntdReleaseInfo>.error(UnsupportedError('Web 不支持应用升级'));

  bool isNewer({required String current, required String latest}) => false;

  AntdReleaseAsset? matchPlatformAsset(List<AntdReleaseAsset> assets) => null;

  Future<String> downloadAsset(
    AntdReleaseAsset asset,
    void Function(int received, int total) onProgress,
  ) =>
      Future<String>.error(UnsupportedError('Web 不支持下载安装包'));

  Future<void> installPackage(String path) =>
      Future<void>.error(UnsupportedError('Web 不支持安装'));
}
