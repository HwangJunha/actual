// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BasketStateNotifier)
final basketStateProvider = BasketStateNotifierProvider._();

final class BasketStateNotifierProvider
    extends $NotifierProvider<BasketStateNotifier, List<BasketItemModel>> {
  BasketStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'basketStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$basketStateNotifierHash();

  @$internal
  @override
  BasketStateNotifier create() => BasketStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<BasketItemModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<BasketItemModel>>(value),
    );
  }
}

String _$basketStateNotifierHash() =>
    r'14111a033802ae3503c37878a4b5a03b5a33577b';

abstract class _$BasketStateNotifier extends $Notifier<List<BasketItemModel>> {
  List<BasketItemModel> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<BasketItemModel>, List<BasketItemModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<BasketItemModel>, List<BasketItemModel>>,
              List<BasketItemModel>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
