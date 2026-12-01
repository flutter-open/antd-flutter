import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import 'github_models.dart';
import 'token_provider.dart';

/// 将 API 异常映射为可读文案。
String githubErrorText(AppLocalizations l10n, Object error) {
  if (error is GithubApiException) {
    if (error.unauthorized) {
      return l10n.issueErrorUnauthorized;
    }
    if (error.rateLimited) {
      return l10n.issueErrorRateLimited;
    }
    return error.message;
  }
  return l10n.issueErrorNetwork;
}

/// 请求用户输入 PAT；保存成功后返回 token。
Future<String?> promptGithubToken(
  BuildContext context,
  WidgetRef ref,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context)!;
  final AntThemeData theme = AntTheme.of(context);
  final TextEditingController controller = TextEditingController();
  final String? token = await showDialog<String>(
    context: context,
    builder: (BuildContext context) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: EdgeInsets.all(theme.s(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                l10n.issueTokenTitle,
                style: TextStyle(
                  fontSize: theme.font.fontSizeHeading4,
                  fontWeight: FontWeight.w600,
                  color: theme.colorText,
                ),
              ),
              SizedBox(height: theme.s(8)),
              Text(
                l10n.issueTokenHint,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  color: theme.colorTextSecondary,
                ),
              ),
              SizedBox(height: theme.s(16)),
              AntInput(
                controller: controller,
                autofocus: true,
                placeholder: l10n.issueTokenPlaceholder,
                prefix: AntdIcon(AntIcons.keyOutlined),
              ),
              SizedBox(height: theme.s(8)),
              Text(
                l10n.issueTokenScopeHint,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  color: theme.colorTextTertiary,
                ),
              ),
              SizedBox(height: theme.s(16)),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  AntButton(
                    onTap: () => Navigator.of(context).pop(),
                    child: Text(l10n.demoClose),
                  ),
                  SizedBox(width: theme.s(8)),
                  AntButton(
                    type: AntButtonType.primary,
                    onTap: () {
                      final String value = controller.text.trim();
                      if (value.isEmpty) {
                        return;
                      }
                      Navigator.of(context).pop(value);
                    },
                    child: Text(l10n.issueTokenSave),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
  controller.dispose();
  if (token == null || token.isEmpty) {
    return null;
  }
  await ref.read(githubTokenProvider.notifier).save(token);
  return token;
}
