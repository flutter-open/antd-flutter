import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../components/demos/demo_registry.dart';
import 'github_models.dart';
import 'issue_create_page.dart';
import 'issue_dialogs.dart';
import 'issue_detail_page.dart';
import 'issue_provider.dart';

/// 问题反馈列表入口。
class IssuePage extends ConsumerStatefulWidget {
  const IssuePage({super.key});

  @override
  ConsumerState<IssuePage> createState() => _IssuePageState();
}

class _IssuePageState extends ConsumerState<IssuePage> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_controller.position.extentAfter < 320) {
      final IssueList notifier = ref.read(issueListProvider.notifier);
      if (notifier.hasMore) {
        notifier.loadMore().catchError((Object _) {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final String? filter = ref.watch(issueFilterProvider);
    final AsyncValue<List<GithubIssue>> issues = ref.watch(issueListProvider);
    final List<AntdComponentDemo> components = antdComponentDemos;
    final List<String> options = <String>[
      'all',
      ...components.map((AntdComponentDemo e) => e.id),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.fromLTRB(
            theme.s(24),
            theme.s(24),
            theme.s(24),
            theme.s(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.issueTitle,
                      style: TextStyle(
                        fontSize: theme.font.fontSizeHeading2,
                        fontWeight: FontWeight.w600,
                        color: theme.colorText,
                      ),
                    ),
                    SizedBox(height: theme.s(6)),
                    Text(
                      l10n.issueSubtitle,
                      style: TextStyle(
                        fontSize: theme.font.fontSizeSM,
                        color: theme.colorTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              AntButton(
                type: AntButtonType.primary,
                onTap: () => _openCreate(context),
                child: Text(l10n.issueCreate),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: theme.s(24)),
          child: Row(
            children: <Widget>[
              SizedBox(
                width: 240,
                child: AntSelect<String>(
                  value: filter ?? 'all',
                  options: options,
                  size: AntSelectSize.small,
                  labelOf: (String value) => value == 'all'
                      ? l10n.issueFilterAll
                      : components
                            .firstWhere((AntdComponentDemo e) => e.id == value)
                            .title,
                  onChange: (String? value) {
                    if (value == null) {
                      return;
                    }
                    ref
                        .read(issueFilterProvider.notifier)
                        .select(value == 'all' ? null : value);
                  },
                ),
              ),
              SizedBox(width: theme.s(16)),
              const _IssueCountsText(),
              const Spacer(),
              _RefreshButton(onTap: () => ref.invalidate(issueListProvider)),
            ],
          ),
        ),
        SizedBox(height: theme.s(12)),
        Expanded(
          child: issues.when(
            loading: () => const Center(child: AntSpin()),
            error: (Object error, StackTrace stack) => _ErrorView(
              message: githubErrorText(l10n, error),
              onRetry: () => ref.invalidate(issueListProvider),
            ),
            data: (List<GithubIssue> items) {
              if (items.isEmpty) {
                return Center(child: AntEmpty(description: l10n.issueEmpty));
              }
              return RefreshIndicator(
                onRefresh: () => ref.read(issueListProvider.notifier).refresh(),
                child: ListView.separated(
                  controller: _controller,
                  padding: EdgeInsets.fromLTRB(
                    theme.s(24),
                    0,
                    theme.s(24),
                    theme.s(24),
                  ),
                  itemCount: items.length + 1,
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: theme.s(10)),
                  itemBuilder: (BuildContext context, int index) {
                    if (index == items.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: AntSpin()),
                      );
                    }
                    return _IssueCard(issue: items[index]);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openCreate(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const IssueCreatePage(),
      ),
    );
    if (mounted) {
      ref.invalidate(issueListProvider);
    }
  }
}

class _IssueCountsText extends ConsumerWidget {
  const _IssueCountsText();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    final AsyncValue<GithubIssueCounts> counts = ref.watch(issueCountsProvider);
    final String text = counts.when(
      loading: () => l10n.issueCountsLoading,
      error: (Object _, StackTrace _) => l10n.issueCountsFailed,
      data: (GithubIssueCounts value) =>
          l10n.issueCounts(value.open, value.closed),
    );
    return Text(
      text,
      style: TextStyle(
        fontSize: theme.font.fontSizeSM,
        color: theme.colorTextSecondary,
      ),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  const _RefreshButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return AntButton(
      size: AntButtonSize.small,
      icon: AntdIcon(AntIcons.reloadOutlined),
      onTap: onTap,
      child: Text(l10n.issueRefresh),
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.issue});

  final GithubIssue issue;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final AntThemeData theme = AntTheme.of(context);
    return AntCard(
      hoverable: true,
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) =>
              IssueDetailPage(number: issue.number),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                '#${issue.number}',
                style: TextStyle(
                  fontFamily: theme.fontFamilyCode,
                  fontSize: theme.font.fontSizeSM,
                  color: theme.colorTextTertiary,
                ),
              ),
              SizedBox(width: theme.s(8)),
              Expanded(
                child: Text(
                  issue.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: theme.font.fontSizeLG,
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
          Wrap(
            spacing: theme.s(8),
            runSpacing: theme.s(8),
            children: <Widget>[
              for (final String label in issue.labels)
                AntTag(
                  color: label.startsWith('comp:')
                      ? AntTagColor.processing
                      : AntTagColor.standard,
                  child: label,
                ),
            ],
          ),
          SizedBox(height: theme.s(8)),
          Text(
            l10n.issueMeta(
              issue.userLogin,
              _formatDate(issue.createdAt),
              issue.comments,
            ),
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

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Center(
      child: AntResultPage(
        status: AntResultPageStatus.error,
        title: l10n.issueLoadFailed,
        subTitle: message,
        buttons: <Widget>[
          AntButton(
            type: AntButtonType.primary,
            onTap: onRetry,
            child: Text(l10n.issueRetry),
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime value) {
  final DateTime local = value.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)}';
}
