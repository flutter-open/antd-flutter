import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../issue/token_provider.dart';

/// GitHub PAT 管理：只显示是否已配置，不回显明文。
class TokenSettings extends ConsumerStatefulWidget {
  const TokenSettings({super.key});

  @override
  ConsumerState<TokenSettings> createState() => _TokenSettingsState();
}

class _TokenSettingsState extends ConsumerState<TokenSettings> {
  final TextEditingController _controller = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AsyncValue<String?> token = ref.watch(githubTokenProvider);
    final bool configured = (token.value ?? '').isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                configured
                    ? l10n.settingsTokenConfigured
                    : l10n.settingsTokenMissing,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  color: configured
                      ? theme.colorSuccess
                      : theme.colorTextTertiary,
                ),
              ),
            ),
            TextButton(
              onPressed: () => launchUrl(
                Uri.parse('https://github.com/settings/tokens'),
              ),
              child: Text(l10n.settingsTokenLink),
            ),
          ],
        ),
        SizedBox(height: theme.s(8)),
        Row(
          children: <Widget>[
            Expanded(
              child: TextField(
                controller: _controller,
                obscureText: true,
                style: TextStyle(color: theme.colorText),
                decoration: InputDecoration(
                  hintText: 'ghp_xxx',
                  hintStyle: TextStyle(color: theme.colorTextPlaceholder),
                  filled: true,
                  fillColor: theme.colorBgContainer,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: theme.s(12),
                    vertical: theme.s(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(theme.borderRadius),
                    borderSide: BorderSide(color: theme.colorBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(theme.borderRadius),
                    borderSide: BorderSide(color: theme.colorPrimary),
                  ),
                ),
              ),
            ),
            SizedBox(width: theme.s(12)),
            AntButton(
              type: AntButtonType.primary,
              loading: _saving,
              onTap: _saving ? null : _save,
              child: Text(l10n.settingsSave),
            ),
            SizedBox(width: theme.s(8)),
            AntButton(
              onTap: configured && !_saving ? _clear : null,
              child: Text(l10n.settingsTokenClear),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _save() async {
    final String value = _controller.text.trim();
    if (value.isEmpty) {
      return;
    }
    setState(() => _saving = true);
    await ref.read(githubTokenProvider.notifier).save(value);
    if (!mounted) {
      return;
    }
    _controller.clear();
    setState(() => _saving = false);
    AntMessage.show(
      context,
      Text(AppLocalizations.of(context)!.settingsTokenSaved),
      type: AntMessageType.success,
    );
  }

  Future<void> _clear() async {
    await ref.read(githubTokenProvider.notifier).clear();
    if (!mounted) {
      return;
    }
    AntMessage.show(
      context,
      Text(AppLocalizations.of(context)!.settingsTokenCleared),
      type: AntMessageType.success,
    );
  }
}
