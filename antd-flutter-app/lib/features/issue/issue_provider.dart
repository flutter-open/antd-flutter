import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'github_api_client.dart';
import 'github_models.dart';

part 'issue_provider.g.dart';

@riverpod
AntdGithubApiClient githubApiClient(Ref ref) =>
    AntdGithubApiClient(ref.watch(dioProvider));

/// 列表页组件筛选（null = 全部）。
@riverpod
class IssueFilter extends _$IssueFilter {
  @override
  String? build() => null;

  void select(String? componentId) => state = componentId;
}

/// Issue 列表：首次加载 + 上拉分页。
@riverpod
class IssueList extends _$IssueList {
  int _page = 0;
  bool _hasMore = true;

  bool get hasMore => _hasMore;

  @override
  Future<List<GithubIssue>> build() async {
    final String? componentId = ref.watch(issueFilterProvider);
    final AntdGithubApiClient client = ref.watch(githubApiClientProvider);
    _page = 1;
    _hasMore = true;
    return client.listIssues(componentId: componentId, page: 1);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> loadMore() async {
    if (!_hasMore) {
      return;
    }
    final List<GithubIssue> current = state.value ?? const <GithubIssue>[];
    if (current.isEmpty) {
      return;
    }
    final String? componentId = ref.read(issueFilterProvider);
    final AntdGithubApiClient client = ref.read(githubApiClientProvider);
    try {
      final List<GithubIssue> next = await client.listIssues(
        componentId: componentId,
        page: _page + 1,
      );
      _page += 1;
      _hasMore = next.length >= 20;
      state = AsyncData<List<GithubIssue>>(<GithubIssue>[...current, ...next]);
    } on Object {
      _hasMore = false;
      rethrow;
    }
  }
}

/// 当前筛选条件下的 open/closed 计数。
@riverpod
Future<GithubIssueCounts> issueCounts(Ref ref) {
  final String? componentId = ref.watch(issueFilterProvider);
  return ref
      .watch(githubApiClientProvider)
      .issueCounts(componentId: componentId);
}

/// 详情 + 评论。
class IssueDetailData {
  const IssueDetailData({required this.issue, required this.comments});

  final GithubIssue issue;
  final List<GithubComment> comments;
}

@riverpod
Future<IssueDetailData> issueDetail(Ref ref, int number) async {
  final AntdGithubApiClient client = ref.watch(githubApiClientProvider);
  final (GithubIssue issue, List<GithubComment> comments) = await (
    client.getIssue(number),
    client.listComments(number),
  ).wait;
  return IssueDetailData(issue: issue, comments: comments);
}
