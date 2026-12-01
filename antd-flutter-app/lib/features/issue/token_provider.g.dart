// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 个人 PAT 存取：secure_storage 优先，CI 注入仅作只读回退。

@ProviderFor(GithubToken)
final githubTokenProvider = GithubTokenProvider._();

/// 个人 PAT 存取：secure_storage 优先，CI 注入仅作只读回退。
final class GithubTokenProvider
    extends $AsyncNotifierProvider<GithubToken, String?> {
  /// 个人 PAT 存取：secure_storage 优先，CI 注入仅作只读回退。
  GithubTokenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'githubTokenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$githubTokenHash();

  @$internal
  @override
  GithubToken create() => GithubToken();
}

String _$githubTokenHash() => r'acb5d54718fcf7f8c52aba5d1f81db35910a01a9';

/// 个人 PAT 存取：secure_storage 优先，CI 注入仅作只读回退。

abstract class _$GithubToken extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
