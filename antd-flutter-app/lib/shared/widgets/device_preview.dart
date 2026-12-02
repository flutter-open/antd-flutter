import 'dart:math' as math;

import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/device_preview/device_preview_provider.dart';
import '../../core/l10n/app_localizations.dart';

/// 在桌面 Web 上以手机视口预览同一套响应式界面。
///
/// 打开后会把子树放进 370×844 的 MediaQuery 中，[AntBreakpoints] 立即
/// 命中移动端分支，从而展示底部导航、单列布局等移动端表现。
class AntdDevicePreview extends ConsumerWidget {
  const AntdDevicePreview({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool enabled = ref.watch(antdDevicePreviewEnabledProvider);
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    if (!enabled) return child;

    final Size screen = MediaQuery.sizeOf(context);
    final double phoneHeight = math.min(844, screen.height - 48);
    const double phoneWidth = 390;

    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: ColoredBox(
            color: theme.colorBgLayout,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F1F1F),
                  borderRadius: BorderRadius.circular(48),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 32,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(38),
                  child: SizedBox(
                    width: phoneWidth - 20,
                    height: phoneHeight,
                    child: MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        size: Size(phoneWidth - 20, phoneHeight),
                        padding: EdgeInsets.zero,
                        viewPadding: EdgeInsets.zero,
                        viewInsets: EdgeInsets.zero,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: theme.s(4),
          right: theme.s(4),
          child: AntButton(
            type: AntButtonType.primary,
            icon: AntdIcon(AntIcons.mobileOutlined),
            onTap: () =>
                ref.read(antdDevicePreviewEnabledProvider.notifier).toggle(),
            child: Text(l10n.devicePreviewExit),
          ),
        ),
      ],
    );
  }
}
