import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/github_constants.dart';

part 'dio_provider.g.dart';

/// 全局 Dio：GitHub API 基地址与固定请求头。
@riverpod
Dio dio(Ref ref) {
  return Dio(
    BaseOptions(
      baseUrl: AntdGithubConstants.apiBaseUrl,
      headers: <String, String>{
        'Accept': 'application/vnd.github+json',
        'X-GitHub-Api-Version': '2022-11-28',
      },
    ),
  );
}
