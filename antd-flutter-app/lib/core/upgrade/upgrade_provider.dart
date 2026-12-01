import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../network/dio_provider.dart';
import 'antd_release.dart';
import 'antd_upgrade_manager.dart';

part 'upgrade_provider.g.dart';

@riverpod
AntdUpgradeManager upgradeManager(Ref ref) =>
    AntdUpgradeManager(ref.watch(dioProvider));

class AntdUpgradeResult {
  const AntdUpgradeResult({
    required this.currentVersion,
    required this.release,
    required this.hasUpdate,
    required this.asset,
  });

  final String currentVersion;
  final AntdReleaseInfo release;
  final bool hasUpdate;
  final AntdReleaseAsset? asset;
}

@riverpod
class AntdUpgradeCheck extends _$AntdUpgradeCheck {
  @override
  Future<AntdUpgradeResult?> build() async => null;

  Future<void> check() async {
    state = const AsyncLoading<AntdUpgradeResult?>();
    try {
      final PackageInfo info = await PackageInfo.fromPlatform();
      final AntdUpgradeManager manager = ref.read(upgradeManagerProvider);
      final AntdReleaseInfo release = await manager.fetchLatestRelease();
      final bool newer = manager.isNewer(
        current: info.version,
        latest: release.tagName,
      );
      state = AsyncData(
        AntdUpgradeResult(
          currentVersion: info.version,
          release: release,
          hasUpdate: newer,
          asset: manager.matchPlatformAsset(release.assets),
        ),
      );
    } on Object catch (error, stack) {
      state = AsyncError<AntdUpgradeResult?>(error, stack);
    }
  }
}

class AntdDownloadState {
  const AntdDownloadState({
    this.downloading = false,
    this.progress = 0,
    this.received = 0,
    this.total = 0,
    this.path,
    this.assetName,
  });

  final bool downloading;
  final double progress;
  final int received;
  final int total;
  final String? path;
  final String? assetName;
}

@riverpod
class AntdUpgradeDownload extends _$AntdUpgradeDownload {
  @override
  AntdDownloadState build() => const AntdDownloadState();

  Future<void> start(AntdReleaseAsset asset) async {
    final AntdUpgradeManager manager = ref.read(upgradeManagerProvider);
    state = AntdDownloadState(downloading: true, assetName: asset.name);
    try {
      final String path = await manager.downloadAsset(
        asset,
        (int received, int total) {
          state = AntdDownloadState(
            downloading: true,
            progress: total > 0 ? received / total : 0,
            received: received,
            total: total,
            assetName: asset.name,
          );
        },
      );
      state = AntdDownloadState(
        progress: 1,
        received: state.total,
        total: state.total,
        path: path,
        assetName: asset.name,
      );
    } on DioException catch (error) {
      state = AntdDownloadState(
        downloading: false,
        assetName: asset.name,
        path: null,
        received: 0,
        total: 0,
        progress: 0,
      );
      throw Exception(error.message ?? 'download failed');
    }
  }

  Future<void> install() async {
    final String? path = state.path;
    if (path == null) {
      return;
    }
    await ref.read(upgradeManagerProvider).installPackage(path);
  }
}
