import 'package:dio/dio.dart';

import '../../core/constants/github_constants.dart';
import 'github_models.dart';

/// GitHub Issue REST 客户端。Token 为空时仅能读取公开数据。
class AntdGithubApiClient {
  const AntdGithubApiClient(this._dio);

  final Dio _dio;

  Future<List<GithubIssue>> listIssues({
    String? componentId,
    int page = 1,
    int perPage = 20,
    String state = 'all',
  }) async {
    final List<GithubIssue> issues = await _guard(() async {
      final Response<List<dynamic>> response = await _dio.get<List<dynamic>>(
        AntdGithubConstants.issuesApi,
        queryParameters: <String, dynamic>{
          'state': state,
          'per_page': perPage,
          'page': page,
          'sort': 'created',
          'direction': 'desc',
          if (componentId != null)
            'labels': AntdGithubConstants.compLabel(componentId),
        },
      );
      return (response.data ?? <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .where((Map<String, dynamic> json) => json['pull_request'] == null)
          .map(GithubIssue.fromJson)
          .toList(growable: false);
    });
    return issues;
  }

  Future<GithubIssue> getIssue(int number) {
    return _guard(() async {
      final Response<Map<String, dynamic>> response = await _dio
          .get<Map<String, dynamic>>(AntdGithubConstants.issueApi(number));
      return GithubIssue.fromJson(response.data!);
    });
  }

  Future<List<GithubComment>> listComments(int number) {
    return _guard(() async {
      final Response<List<dynamic>> response = await _dio.get<List<dynamic>>(
        AntdGithubConstants.issueCommentsApi(number),
        queryParameters: const <String, dynamic>{'per_page': 100},
      );
      return (response.data ?? <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(GithubComment.fromJson)
          .toList(growable: false);
    });
  }

  Future<GithubIssue> createIssue({
    required String title,
    required String body,
    required List<String> labels,
    required String token,
  }) {
    return _guard(() async {
      final Response<Map<String, dynamic>> response = await _dio
          .post<Map<String, dynamic>>(
            AntdGithubConstants.issuesApi,
            data: <String, dynamic>{
              'title': title,
              'body': body,
              'labels': labels,
            },
            options: Options(
              headers: <String, String>{'Authorization': 'Bearer $token'},
            ),
          );
      return GithubIssue.fromJson(response.data!);
    });
  }

  Future<GithubIssueCounts> issueCounts({String? componentId}) async {
    final String labelFilter = componentId == null
        ? ''
        : ' label:${AntdGithubConstants.compLabel(componentId)}';
    final int open = await _searchCount(
      'repo:${AntdGithubConstants.owner}/${AntdGithubConstants.repo} is:issue state:open$labelFilter',
    );
    final int closed = await _searchCount(
      'repo:${AntdGithubConstants.owner}/${AntdGithubConstants.repo} is:issue state:closed$labelFilter',
    );
    return GithubIssueCounts(open: open, closed: closed);
  }

  Future<int> _searchCount(String query) {
    return _guard(() async {
      final Response<Map<String, dynamic>> response = await _dio
          .get<Map<String, dynamic>>(
            AntdGithubConstants.searchIssuesApi,
            queryParameters: <String, dynamic>{'q': query, 'per_page': 1},
          );
      return response.data?['total_count'] as int? ?? 0;
    });
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (error) {
      final int? status = error.response?.statusCode;
      final dynamic data = error.response?.data;
      final String detail = data is Map<String, dynamic>
          ? (data['message'] as String? ?? error.message ?? '')
          : (error.message ?? '');
      throw GithubApiException(
        detail.isEmpty ? 'GitHub 请求失败' : detail,
        statusCode: status,
      );
    }
  }
}
