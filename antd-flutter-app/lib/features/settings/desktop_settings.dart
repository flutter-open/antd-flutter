import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/window/antd_window_manager.dart';
import '../../core/window/window_settings_provider.dart';

class DesktopSettings extends ConsumerWidget {
  const DesktopSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AsyncValue<AntdWindowSettings> settings =
        ref.watch(antdWindowSettingsProvider);
    return settings.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: AntSpin()),
      ),
      error: (Object error, StackTrace stack) => Text(
        '$error',
        style: TextStyle(color: theme.colorError),
      ),
      data: (AntdWindowSettings data) {
        final List<_Preset> presets = <_Preset>[
          _Preset('compact', l10n.settingsPresetCompact,
              const Size(960, 600)),
          _Preset('default', l10n.settingsPresetDefault,
              AntdWindowManager.defaultSize),
          _Preset('wide', l10n.settingsPresetWide,
              const Size(1600, 1000)),
          if (data.screenSize != null)
            _Preset(
              'fit',
              l10n.settingsPresetFit,
              Size(
                data.screenSize!.width * 0.9,
                data.screenSize!.height * 0.9,
              ),
            ),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _RowLabel(l10n.settingsWindowSize),
            Wrap(
              spacing: theme.s(8),
              runSpacing: theme.s(8),
              children: <Widget>[
                for (final _Preset preset in presets)
                  AntButton(
                    type: preset.key == 'fit'
                        ? AntButtonType.dashed
                        : AntButtonType.normal,
                    onTap: () {
                      if (preset.key == 'fit') {
                        ref
                            .read(antdWindowSettingsProvider.notifier)
                            .fitToScreen();
                      } else {
                        ref
                            .read(antdWindowSettingsProvider.notifier)
                            .applySize(preset.size);
                      }
                    },
                    child: Text(
                      '${preset.label}  '
                      '${preset.size.width.round()}×${preset.size.height.round()}',
                    ),
                  ),
              ],
            ),
            SizedBox(height: theme.s(16)),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    l10n.settingsRememberWindow,
                    style: TextStyle(
                      fontSize: theme.font.fontSize,
                      color: theme.colorText,
                    ),
                  ),
                ),
                AntSwitch(
                  checked: data.rememberSize,
                  onChange: (bool value) => ref
                      .read(antdWindowSettingsProvider.notifier)
                      .setRememberSize(value),
                ),
              ],
            ),
            SizedBox(height: theme.s(16)),
            Row(
              children: <Widget>[
                Text(
                  l10n.settingsCurrentSize,
                  style: TextStyle(
                    fontSize: theme.font.fontSize,
                    color: theme.colorTextSecondary,
                  ),
                ),
                SizedBox(width: theme.s(8)),
                Text(
                  '${data.currentSize.width.round()} × '
                  '${data.currentSize.height.round()}',
                  style: TextStyle(
                    fontFamily: theme.fontFamilyCode,
                    fontSize: theme.font.fontSize,
                    color: theme.colorText,
                  ),
                ),
                const Spacer(),
                AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  onTap: () => ref
                      .read(antdWindowSettingsProvider.notifier)
                      .refreshCurrentSize(),
                  child: Text(l10n.settingsRefreshSize),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Preset {
  const _Preset(this.key, this.label, this.size);

  final String key;
  final String label;
  final Size size;
}

class _RowLabel extends StatelessWidget {
  const _RowLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: theme.s(8)),
      child: Text(
        text,
        style: TextStyle(
          fontSize: theme.font.fontSize,
          fontWeight: FontWeight.w600,
          color: theme.colorText,
        ),
      ),
    );
  }
}
