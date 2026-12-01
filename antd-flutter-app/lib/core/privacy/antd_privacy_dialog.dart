import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/github_constants.dart';
import '../l10n/app_localizations.dart';
import 'privacy_provider.dart';

/// 隐私政策弹窗（全屏，不可绕过）。
class AntdPrivacyDialog extends ConsumerWidget {
  const AntdPrivacyDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.privacyTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.privacySummary),
                      const SizedBox(height: 8),
                      AntButton(
                        type: AntButtonType.link,
                        onTap: () => launchUrl(
                          Uri.parse(AntdGithubConstants.privacyPolicyUrl),
                          mode: LaunchMode.externalApplication,
                        ),
                        child: Text(l10n.privacyViewFull),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AntButton(
                      onTap: () => _confirmDisagree(context, l10n),
                      child: Text(l10n.privacyDisagree),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AntButton(
                      type: AntButtonType.primary,
                      onTap: () =>
                          ref.read(antdPrivacyAgreedProvider.notifier).agree(),
                      child: Text(l10n.privacyAgree),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDisagree(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.privacyDisagreeConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.privacyDisagree),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.privacyAgree),
          ),
        ],
      ),
    );
    if (result == true) {
      await SystemNavigator.pop();
    }
  }
}
