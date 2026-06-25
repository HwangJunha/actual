// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(redirect)
final redirectProvider = RedirectFamily._();

final class RedirectProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  RedirectProvider._({
    required RedirectFamily super.from,
    required GoRouterState super.argument,
  }) : super(
         retry: null,
         name: r'redirectProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$redirectHash();

  @override
  String toString() {
    return r'redirectProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    final argument = this.argument as GoRouterState;
    return redirect(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RedirectProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$redirectHash() => r'460931fb678b5bb2d9f2b9c95c1e64e526bc5249';

final class RedirectFamily extends $Family
    with $FunctionalFamilyOverride<String?, GoRouterState> {
  RedirectFamily._()
    : super(
        retry: null,
        name: r'redirectProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RedirectProvider call(GoRouterState state) =>
      RedirectProvider._(argument: state, from: this);

  @override
  String toString() => r'redirectProvider';
}
