import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import 'github_models.dart';
import 'issue_dialogs.dart';
import 'issue_provider.dart';

/// Issue 详情与评论。
class IssueDetailPage extends ConsumerWidget {
  const IssueDetailPage({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AsyncValue<IssueDetailData> detail = ref.watch(
      issueDetailProvider(number),
    );
    return Scaffold(
      backgroundColor: theme.colorBgLayout,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _DetailHeader(number: number, htmlUrl: detail.value?.issue.htmlUrl),
            Expanded(
              child: detail.when(
                loading: () => const Center(child: AntSpin()),
                error: (Object error, StackTrace stack) => Center(
                  child: AntResultPage(
                    status: AntResultPageStatus.error,
                    title: l10n.issueLoadFailed,
                    subTitle: githubErrorText(l10n, error),
                    buttons: <Widget>[
                      AntButton(
                        type: AntButtonType.primary,
                        onTap: () =>
                            ref.invalidate(issueDetailProvider(number)),
                        child: Text(l10n.issueRetry),
                      ),
                    ],
                  ),
                ),
                data: (IssueDetailData data) => _DetailBody(data: data),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({required this.number, this.htmlUrl});

  final int number;
  final String? htmlUrl;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return Container(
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
            '#$number',
            style: TextStyle(
              fontFamily: theme.fontFamilyCode,
              fontSize: theme.font.fontSizeLG,
              color: theme.colorText,
            ),
          ),
          const Spacer(),
          if (htmlUrl != null && htmlUrl!.isNotEmpty)
            AntButton(
              type: AntButtonType.text,
              icon: AntdIcon(AntIcons.exportOutlined),
              onTap: () => launchUrl(Uri.parse(htmlUrl!)),
              child: Text(AppLocalizations.of(context)!.issueOpenInGithub),
            ),
        ],
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.data});

  final IssueDetailData data;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final GithubIssue issue = data.issue;
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: theme.s(24),
        vertical: theme.s(20),
      ),
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Text(
                issue.title,
                style: TextStyle(
                  fontSize: theme.font.fontSizeHeading3,
                  fontWeight: FontWeight.w600,
                  color: theme.colorText,
                ),
              ),
            ),
            SizedBox(width: theme.s(12)),
            AntTag(
              color: issue.isOpen
                  ? AntTagColor.processing
                  : AntTagColor.success,
              child: issue.isOpen ? l10n.issueOpen : l10n.issueClosed,
            ),
          ],
        ),
        SizedBox(height: theme.s(8)),
        Text(
          l10n.issueDetailMeta(
            issue.userLogin,
            _formatDateTime(issue.createdAt),
            issue.comments,
          ),
          style: TextStyle(
            fontSize: theme.font.fontSizeSM,
            color: theme.colorTextTertiary,
          ),
        ),
        SizedBox(height: theme.s(12)),
        Wrap(
          spacing: theme.s(8),
          runSpacing: theme.s(8),
          children: <Widget>[
            for (final String label in issue.labels)
              AntTag(color: AntTagColor.standard, child: label),
          ],
        ),
        SizedBox(height: theme.s(20)),
        _BodyCard(
          title: l10n.issueBodyTitle,
          body: issue.body.isEmpty ? l10n.issueBodyEmpty : issue.body,
        ),
        SizedBox(height: theme.s(24)),
        Text(
          l10n.issueCommentsTitle(data.comments.length),
          style: TextStyle(
            fontSize: theme.font.fontSizeLG,
            fontWeight: FontWeight.w600,
            color: theme.colorText,
          ),
        ),
        SizedBox(height: theme.s(12)),
        if (data.comments.isEmpty)
          Text(
            l10n.issueCommentsEmpty,
            style: TextStyle(
              fontSize: theme.font.fontSizeSM,
              color: theme.colorTextTertiary,
            ),
          )
        else
          for (final GithubComment comment in data.comments)
            Padding(
              padding: EdgeInsets.only(bottom: theme.s(12)),
              child: _CommentCard(comment: comment),
            ),
      ],
    );
  }
}

class _BodyCard extends StatelessWidget {
  const _BodyCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      title: Text(title),
      child: SelectableText(
        body,
        style: TextStyle(
          fontSize: theme.font.fontSize,
          height: 1.7,
          color: theme.colorText,
        ),
      ),
    );
  }
}

class _CommentCard extends StatelessWidget {
  const _CommentCard({required this.comment});

  final GithubComment comment;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              AntdIcon(
                AntIcons.userOutlined,
                size: 14,
                color: theme.colorTextTertiary,
              ),
              SizedBox(width: theme.s(6)),
              Text(
                comment.userLogin,
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  fontWeight: FontWeight.w600,
                  color: theme.colorTextSecondary,
                ),
              ),
              const Spacer(),
              Text(
                _formatDateTime(comment.createdAt),
                style: TextStyle(
                  fontSize: theme.font.fontSizeSM,
                  color: theme.colorTextTertiary,
                ),
              ),
            ],
          ),
          SizedBox(height: theme.s(8)),
          SelectableText(
            comment.body,
            style: TextStyle(
              fontSize: theme.font.fontSize,
              height: 1.7,
              color: theme.colorText,
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDateTime(DateTime value) {
  final DateTime local = value.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)} '
      '${two(local.hour)}:${two(local.minute)}';
}
