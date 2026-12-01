import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/github_constants.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/upgrade/antd_release.dart';
import '../../core/upgrade/upgrade_provider.dart';

/// 关于分组里的升级检查与下载进度（Web 不渲染）。
class UpgradeSection extends ConsumerWidget {
  const UpgradeSection({super.key, required this.currentVersion});

  final String currentVersion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AsyncValue<AntdUpgradeResult?> check = ref.watch(
      antdUpgradeCheckProvider,
    );
    final AntdDownloadState download = ref.watch(antdUpgradeDownloadProvider);
    final bool ios = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '${l10n.settingsVersion}  $currentVersion',
              style: TextStyle(
                fontSize: theme.font.fontSize,
                color: theme.colorTextSecondary,
              ),
            ),
            const Spacer(),
            if (ios)
              AntButton(
                type: AntButtonType.link,
                onTap: () =>
                    launchUrl(Uri.parse(AntdGithubConstants.releasesPageUrl)),
                child: Text(l10n.upgradeGoRelease),
              )
            else
              AntButton(
                type: AntButtonType.primary,
                loading: check.isLoading,
                onTap: check.isLoading
                    ? null
                    : () => _check(context, ref, l10n),
                child: Text(l10n.upgradeCheck),
              ),
          ],
        ),
        if (check.hasError) ...<Widget>[
          SizedBox(height: theme.s(8)),
          Text(
            '${check.error}',
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorError,
            ),
          ),
        ],
        if (download.downloading) ...<Widget>[
          SizedBox(height: theme.s(12)),
          Text(
            l10n.upgradeDownloading(
              (download.progress * 100).round(),
              _mb(download.received),
              _mb(download.total),
            ),
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextSecondary,
            ),
          ),
          SizedBox(height: theme.s(6)),
          AntProgress(percent: (download.progress * 100).toDouble()),
        ],
        if (!download.downloading && download.path != null) ...<Widget>[
          SizedBox(height: theme.s(12)),
          Align(
            alignment: Alignment.centerRight,
            child: AntButton(
              type: AntButtonType.primary,
              onTap: () =>
                  ref.read(antdUpgradeDownloadProvider.notifier).install(),
              child: Text(l10n.upgradeInstall),
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _check(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    await ref.read(antdUpgradeCheckProvider.notifier).check();
    if (!context.mounted) {
      return;
    }
    final AsyncValue<AntdUpgradeResult?> state = ref.read(
      antdUpgradeCheckProvider,
    );
    final AntdUpgradeResult? result = state.value;
    if (result == null) {
      return;
    }
    if (!result.hasUpdate) {
      AntMessage.show(
        context,
        Text(l10n.upgradeLatest),
        type: AntMessageType.success,
      );
      return;
    }
    final AntdReleaseAsset? asset = result.asset;
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        final AntThemeData theme = AntTheme.of(context);
        return AlertDialog(
          title: Text(l10n.upgradeNewVersion(result.release.tagName)),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              child: Text(
                result.release.body.trim().isEmpty
                    ? l10n.upgradeNoNotes
                    : result.release.body,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  height: 1.6,
                  color: theme.colorTextSecondary,
                ),
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.settingsCancel),
            ),
            if (asset != null)
              AntButton(
                type: AntButtonType.primary,
                onTap: () {
                  Navigator.of(context).pop();
                  ref.read(antdUpgradeDownloadProvider.notifier).start(asset);
                },
                child: Text(l10n.upgradeDownload),
              )
            else
              TextButton(
                onPressed: () => launchUrl(Uri.parse(result.release.htmlUrl)),
                child: Text(l10n.upgradeGoRelease),
              ),
          ],
        );
      },
    );
  }

  String _mb(int bytes) => (bytes / (1024 * 1024)).toStringAsFixed(1);
}
