// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_me_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserMeStateNotifier)
final userMeStateProvider = UserMeStateNotifierProvider._();

final class UserMeStateNotifierProvider
    extends $NotifierProvider<UserMeStateNotifier, UserModelBase?> {
  UserMeStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userMeStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userMeStateNotifierHash();

  @$internal
  @override
  UserMeStateNotifier create() => UserMeStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserModelBase? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserModelBase?>(value),
    );
  }
}

String _$userMeStateNotifierHash() =>
    r'03f26b5fe5b7fc78ac3cfd0f964a115de5f0f0af';

abstract class _$UserMeStateNotifier extends $Notifier<UserModelBase?> {
  UserModelBase? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UserModelBase?, UserModelBase?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserModelBase?, UserModelBase?>,
              UserModelBase?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
