/// GitHub Issue 精简模型（只保留 App 展示所需字段）。
class GithubIssue {
  const GithubIssue({
    required this.number,
    required this.title,
    required this.body,
    required this.state,
    required this.labels,
    required this.userLogin,
    required this.createdAt,
    required this.updatedAt,
    required this.comments,
    required this.htmlUrl,
  });

  factory GithubIssue.fromJson(Map<String, dynamic> json) {
    final List<dynamic> rawLabels =
        json['labels'] as List<dynamic>? ?? <dynamic>[];
    return GithubIssue(
      number: json['number'] as int,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      state: json['state'] as String? ?? 'open',
      labels: rawLabels
          .map(
            (dynamic e) => (e as Map<String, dynamic>)['name'] as String? ?? '',
          )
          .where((String e) => e.isNotEmpty)
          .toList(growable: false),
      userLogin:
          (json['user'] as Map<String, dynamic>?)?['login'] as String? ??
          'unknown',
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      updatedAt:
          DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.now(),
      comments: json['comments'] as int? ?? 0,
      htmlUrl: json['html_url'] as String? ?? '',
    );
  }

  final int number;
  final String title;
  final String body;
  final String state;
  final List<String> labels;
  final String userLogin;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int comments;
  final String htmlUrl;

  bool get isOpen => state == 'open';

  /// 组件 id：从 `comp:<id>` 标签中解析。
  String? get componentId {
    for (final String label in labels) {
      if (label.startsWith('comp:')) {
        return label.substring('comp:'.length);
      }
    }
    return null;
  }
}

/// Issue 评论。
class GithubComment {
  const GithubComment({
    required this.id,
    required this.userLogin,
    required this.body,
    required this.createdAt,
  });

  factory GithubComment.fromJson(Map<String, dynamic> json) => GithubComment(
    id: json['id'] as int,
    userLogin:
        (json['user'] as Map<String, dynamic>?)?['login'] as String? ??
        'unknown',
    body: json['body'] as String? ?? '',
    createdAt:
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.now(),
  );

  final int id;
  final String userLogin;
  final String body;
  final DateTime createdAt;
}

/// 组件维度的问题计数。
class GithubIssueCounts {
  const GithubIssueCounts({required this.open, required this.closed});

  static const GithubIssueCounts zero = GithubIssueCounts(open: 0, closed: 0);

  final int open;
  final int closed;
}

/// GitHub API 业务异常，便于 UI 区分 401 / 限流 / 网络。
class GithubApiException implements Exception {
  const GithubApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  bool get unauthorized => statusCode == 401;
  bool get rateLimited => statusCode == 403 || statusCode == 429;

  @override
  String toString() => 'GithubApiException($statusCode): $message';
}
