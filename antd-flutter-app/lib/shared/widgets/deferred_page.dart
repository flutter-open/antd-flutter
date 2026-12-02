import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/web/antd_web_url_manager.dart';

/// 业务页面延迟加载壳：加载中 / 失败重试 / 完成后才构造页面。
class DeferredPage extends StatefulWidget {
  const DeferredPage({super.key, required this.load, required this.builder});

  final Future<void> Function() load;
  final Widget Function() builder;

  @override
  State<DeferredPage> createState() => _DeferredPageState();
}

class _DeferredPageState extends State<DeferredPage> {
  late Future<void> _future = widget.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const DeferredLoadingPlaceholder();
        }
        if (snapshot.hasError) {
          return DeferredErrorPlaceholder(
            onRetry: () => setState(() => _future = widget.load()),
          );
        }
        return widget.builder();
      },
    );
  }
}

class DeferredLoadingPlaceholder extends StatelessWidget {
  const DeferredLoadingPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const AntSpin(),
          SizedBox(height: theme.s(12)),
          Text(
            AppLocalizations.of(context)!.deferredLoading,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextTertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class DeferredErrorPlaceholder extends StatelessWidget {
  const DeferredErrorPlaceholder({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Center(
      child: AntErrorBlock(
        title: l10n.deferredFailed,
        description: l10n.deferredFailedHint,
        children: AntSpace(
          size: AntSpaceSize.small(),
          children: <Widget>[
            AntButton(
              onTap: onRetry,
              child: Text(l10n.deferredRetry),
            ),
            if (kIsWeb)
              AntButton(
                type: AntButtonType.primary,
                onTap: AntdWebUrlManager.hardReload,
                child: Text(l10n.deferredReload),
              ),
          ],
        ),
      ),
    );
  }
}
