// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(githubApiClient)
final githubApiClientProvider = GithubApiClientProvider._();

final class GithubApiClientProvider
    extends
        $FunctionalProvider<
          AntdGithubApiClient,
          AntdGithubApiClient,
          AntdGithubApiClient
        >
    with $Provider<AntdGithubApiClient> {
  GithubApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'githubApiClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$githubApiClientHash();

  @$internal
  @override
  $ProviderElement<AntdGithubApiClient> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AntdGithubApiClient create(Ref ref) {
    return githubApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AntdGithubApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AntdGithubApiClient>(value),
    );
  }
}

String _$githubApiClientHash() => r'e26dbdfdf26ad63bda637216b4917fb7ef252a71';

/// 列表页组件筛选（null = 全部）。

@ProviderFor(IssueFilter)
final issueFilterProvider = IssueFilterProvider._();

/// 列表页组件筛选（null = 全部）。
final class IssueFilterProvider
    extends $NotifierProvider<IssueFilter, String?> {
  /// 列表页组件筛选（null = 全部）。
  IssueFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'issueFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$issueFilterHash();

  @$internal
  @override
  IssueFilter create() => IssueFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$issueFilterHash() => r'3ea3f66601d523a3ea6bb627747e73d2ae78fe24';

/// 列表页组件筛选（null = 全部）。

abstract class _$IssueFilter extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Issue 列表：首次加载 + 上拉分页。

@ProviderFor(IssueList)
final issueListProvider = IssueListProvider._();

/// Issue 列表：首次加载 + 上拉分页。
final class IssueListProvider
    extends $AsyncNotifierProvider<IssueList, List<GithubIssue>> {
  /// Issue 列表：首次加载 + 上拉分页。
  IssueListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'issueListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$issueListHash();

  @$internal
  @override
  IssueList create() => IssueList();
}

String _$issueListHash() => r'd01dea3c33326fd4f6b5cf41b5084fbdad9d6e08';

/// Issue 列表：首次加载 + 上拉分页。

abstract class _$IssueList extends $AsyncNotifier<List<GithubIssue>> {
  FutureOr<List<GithubIssue>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<GithubIssue>>, List<GithubIssue>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<GithubIssue>>, List<GithubIssue>>,
              AsyncValue<List<GithubIssue>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 当前筛选条件下的 open/closed 计数。

@ProviderFor(issueCounts)
final issueCountsProvider = IssueCountsProvider._();

/// 当前筛选条件下的 open/closed 计数。

final class IssueCountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<GithubIssueCounts>,
          GithubIssueCounts,
          FutureOr<GithubIssueCounts>
        >
    with
        $FutureModifier<GithubIssueCounts>,
        $FutureProvider<GithubIssueCounts> {
  /// 当前筛选条件下的 open/closed 计数。
  IssueCountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'issueCountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$issueCountsHash();

  @$internal
  @override
  $FutureProviderElement<GithubIssueCounts> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GithubIssueCounts> create(Ref ref) {
    return issueCounts(ref);
  }
}

String _$issueCountsHash() => r'4ce7b48d34425c7780fec500e87d68e3b506e715';

@ProviderFor(issueDetail)
final issueDetailProvider = IssueDetailFamily._();

final class IssueDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<IssueDetailData>,
          IssueDetailData,
          FutureOr<IssueDetailData>
        >
    with $FutureModifier<IssueDetailData>, $FutureProvider<IssueDetailData> {
  IssueDetailProvider._({
    required IssueDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'issueDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$issueDetailHash();

  @override
  String toString() {
    return r'issueDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<IssueDetailData> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IssueDetailData> create(Ref ref) {
    final argument = this.argument as int;
    return issueDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is IssueDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$issueDetailHash() => r'43e3cbe540a9133b5f5b92c52739449f0dfc97c2';

final class IssueDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<IssueDetailData>, int> {
  IssueDetailFamily._()
    : super(
        retry: null,
        name: r'issueDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  IssueDetailProvider call(int number) =>
      IssueDetailProvider._(argument: number, from: this);

  @override
  String toString() => r'issueDetailProvider';
}
