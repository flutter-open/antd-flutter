import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// 展示自研 Demo 源码，支持复制。
///
/// 语法高亮库尚未选定，当前使用等宽文本 + 主题背景色；
/// 选定后只替换内部渲染，不改调用方。
class AntdCodeBlock extends StatefulWidget {
  const AntdCodeBlock({super.key, required this.assetPath, this.title});

  final String assetPath;
  final String? title;

  @override
  State<AntdCodeBlock> createState() => _AntdCodeBlockState();
}

class _AntdCodeBlockState extends State<AntdCodeBlock> {
  late Future<String> _source;

  @override
  void initState() {
    super.initState();
    _source = DefaultAssetBundle.of(context).loadString(widget.assetPath);
  }

  @override
  void didUpdateWidget(covariant AntdCodeBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      _source = DefaultAssetBundle.of(context).loadString(widget.assetPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return FutureBuilder<String>(
      future: _source,
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: AntSpin()),
          );
        }
        if (snapshot.hasError) {
          return AntAlert(
            type: AntAlertType.error,
            message: '源码加载失败：${snapshot.error}',
            showIcon: true,
          );
        }
        final String source = snapshot.data ?? '';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    widget.title ?? widget.assetPath,
                    style: TextStyle(
                      color: theme.colorTextSecondary,
                      fontSize: theme.font.fontSizeSM,
                    ),
                  ),
                ),
                AntButton(
                  type: AntButtonType.text,
                  size: AntButtonSize.small,
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: source));
                    if (!context.mounted) {
                      return;
                    }
                    AntMessage.show(
                      context,
                      const Text('已复制源码'),
                      type: AntMessageType.success,
                    );
                  },
                  child: const Text('复制'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorFillTertiary,
                borderRadius: BorderRadius.circular(
                  theme.radius.borderRadiusLG,
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SelectableText(
                  source,
                  style: TextStyle(
                    fontFamily: theme.fontFamilyCode,
                    fontSize: theme.font.fontSizeSM,
                    height: 1.6,
                    color: theme.colorText,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
