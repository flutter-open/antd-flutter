import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/github_constants.dart';
import '../../core/l10n/app_localizations.dart';
import '../components/demos/demo_registry.dart';
import 'github_models.dart';
import 'issue_dialogs.dart';
import 'issue_detail_page.dart';
import 'issue_provider.dart';
import 'token_provider.dart';

/// 提交 Issue：组件 + 标题 + 正文，自动拼接 [组件名] 前缀并附加 comp 标签。
class IssueCreatePage extends ConsumerStatefulWidget {
  const IssueCreatePage({super.key});

  @override
  ConsumerState<IssueCreatePage> createState() => _IssueCreatePageState();
}

class _IssueCreatePageState extends ConsumerState<IssueCreatePage> {
  final TextEditingController _summary = TextEditingController();
  final TextEditingController _body = TextEditingController();
  String? _componentId;
  bool _submitting = false;
  String? _error;

  AntdComponentDemo? get _component {
    for (final AntdComponentDemo item in antdComponentDemos) {
      if (item.id == _componentId) {
        return item;
      }
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    if (antdComponentDemos.isNotEmpty) {
      _componentId = antdComponentDemos.first.id;
    }
  }

  @override
  void dispose() {
    _summary.dispose();
    _body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AntdComponentDemo? component = _component;
    final String previewTitle = component == null
        ? l10n.issueTitlePreviewEmpty
        : l10n.issueTitlePreview(component.title, _summary.text.trim());
    return Scaffold(
      backgroundColor: theme.colorBgLayout,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              height: 56,
              padding: EdgeInsets.symmetric(horizontal: theme.s(12)),
              decoration: BoxDecoration(
                color: theme.colorBgContainer,
                border: Border(bottom: BorderSide(color: theme.colorSplit)),
              ),
              child: Row(
                children: <Widget>[
                  AntButton(
                    type: AntButtonType.text,
                    icon: AntdIcon(AntIcons.arrowLeftOutlined),
                    onTap: () => Navigator.of(context).maybePop(),
                    child: const Text(''),
                  ),
                  SizedBox(width: theme.s(8)),
                  Text(
                    l10n.issueCreate,
                    style: TextStyle(
                      fontSize: theme.font.fontSizeLG,
                      fontWeight: FontWeight.w600,
                      color: theme.colorText,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: ListView(
                    padding: EdgeInsets.all(theme.s(24)),
                    children: <Widget>[
                      _FieldLabel(l10n.issueFormComponent, required: true),
                      AntSelect<String>(
                        value: _componentId,
                        options: antdComponentDemos
                            .map((AntdComponentDemo e) => e.id)
                            .toList(growable: false),
                        labelOf: (String value) => antdComponentDemos
                            .firstWhere((AntdComponentDemo e) => e.id == value)
                            .title,
                        onChange: (String? value) {
                          if (value != null) {
                            setState(() => _componentId = value);
                          }
                        },
                      ),
                      SizedBox(height: theme.s(20)),
                      _FieldLabel(l10n.issueFormTitle, required: true),
                      AntInput(
                        controller: _summary,
                        placeholder: l10n.issueFormTitleHint,
                        maxLength: 120,
                        onChange: (_) => setState(() => _error = null),
                      ),
                      SizedBox(height: theme.s(8)),
                      Text(
                        previewTitle,
                        style: TextStyle(
                          fontFamily: theme.fontFamilyCode,
                          fontSize: theme.font.fontSizeSM,
                          color: theme.colorTextSecondary,
                        ),
                      ),
                      SizedBox(height: theme.s(20)),
                      _FieldLabel(l10n.issueFormBody, required: true),
                      TextField(
                        controller: _body,
                        onChanged: (_) {
                          if (_error != null) {
                            setState(() => _error = null);
                          }
                        },
                        maxLines: 10,
                        minLines: 6,
                        style: TextStyle(
                          fontSize: theme.font.fontSize,
                          color: theme.colorText,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.issueFormBodyHint,
                          hintStyle: TextStyle(
                            color: theme.colorTextPlaceholder,
                          ),
                          filled: true,
                          fillColor: theme.colorBgContainer,
                          contentPadding: EdgeInsets.all(theme.s(12)),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              theme.borderRadius,
                            ),
                            borderSide: BorderSide(color: theme.colorBorder),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              theme.borderRadius,
                            ),
                            borderSide: BorderSide(color: theme.colorPrimary),
                          ),
                        ),
                      ),
                      SizedBox(height: theme.s(12)),
                      Text(
                        l10n.issueFormLabelHint,
                        style: TextStyle(
                          fontSize: theme.font.fontSizeSM,
                          color: theme.colorTextTertiary,
                        ),
                      ),
                      if (_error != null) ...<Widget>[
                        SizedBox(height: theme.s(12)),
                        AntAlert(
                          type: AntAlertType.error,
                          showIcon: true,
                          message: _error!,
                        ),
                      ],
                      SizedBox(height: theme.s(24)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          AntButton(
                            onTap: _submitting
                                ? null
                                : () => Navigator.of(context).maybePop(),
                            child: Text(l10n.issueCancel),
                          ),
                          SizedBox(width: theme.s(12)),
                          AntButton(
                            type: AntButtonType.primary,
                            loading: _submitting,
                            onTap: _submitting
                                ? null
                                : () => _submit(ref, l10n),
                            child: Text(l10n.issueSubmit),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(WidgetRef ref, AppLocalizations l10n) async {
    final AntdComponentDemo? component = _component;
    final String summary = _summary.text.trim();
    final String body = _body.text.trim();
    if (component == null || summary.isEmpty || body.isEmpty) {
      setState(() => _error = l10n.issueFormRequired);
      return;
    }
    setState(() {
      _error = null;
      _submitting = true;
    });
    try {
      String? token = await ref.read(githubTokenProvider.future);
      if (!mounted) {
        return;
      }
      token ??= await promptGithubToken(context, ref);
      if (token == null) {
        setState(() {
          _submitting = false;
          _error = l10n.issueTokenRequired;
        });
        return;
      }
      final GithubIssue created = await ref
          .read(githubApiClientProvider)
          .createIssue(
            title: l10n.issueTitlePreview(component.title, summary),
            body: body,
            labels: <String>[
              AntdGithubConstants.compLabel(component.id),
              AntdGithubConstants.typeBug,
            ],
            token: token,
          );
      ref.invalidate(issueListProvider);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) =>
              IssueDetailPage(number: created.number),
        ),
      );
    } on Object catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _submitting = false;
        _error = githubErrorText(l10n, error);
      });
    }
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {this.required = false});

  final String text;
  final bool required;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: theme.s(8)),
      child: Row(
        children: <Widget>[
          Text(
            text,
            style: TextStyle(
              fontSize: theme.font.fontSize,
              fontWeight: FontWeight.w600,
              color: theme.colorText,
            ),
          ),
          if (required)
            Text(
              ' *',
              style: TextStyle(
                fontSize: theme.font.fontSize,
                color: theme.colorError,
              ),
            ),
        ],
      ),
    );
  }
}
