import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/github_constants.dart';

part 'token_provider.g.dart';

/// 个人 PAT 存取：secure_storage 优先，CI 注入仅作只读回退。
@riverpod
class GithubToken extends _$GithubToken {
  static const String _storageKey = 'antd_github_token';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<String?> build() async {
    try {
      final String? stored = await _storage.read(key: _storageKey);
      if (stored != null && stored.trim().isNotEmpty) {
        return stored.trim();
      }
    } on Object {
      // Web/不支持加密存储的平台读取失败时回退到 CI Token。
    }
    final String ciToken = AntdGithubConstants.ciToken.trim();
    return ciToken.isEmpty ? null : ciToken;
  }

  Future<void> save(String token) async {
    final String value = token.trim();
    await _storage.write(key: _storageKey, value: value);
    state = AsyncData<String?>(value);
  }

  Future<void> clear() async {
    await _storage.delete(key: _storageKey);
    final String ciToken = AntdGithubConstants.ciToken.trim();
    state = AsyncData<String?>(ciToken.isEmpty ? null : ciToken);
  }
}
