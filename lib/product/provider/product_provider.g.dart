// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductStateNotifier)
final productStateProvider = ProductStateNotifierProvider._();

final class ProductStateNotifierProvider
    extends $NotifierProvider<ProductStateNotifier, CursorPaginationBase> {
  ProductStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productStateNotifierHash();

  @$internal
  @override
  ProductStateNotifier create() => ProductStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CursorPaginationBase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CursorPaginationBase>(value),
    );
  }
}

String _$productStateNotifierHash() =>
    r'ec8583954d64e839e9d3c0998fae3139edbb41e1';

abstract class _$ProductStateNotifier extends $Notifier<CursorPaginationBase> {
  CursorPaginationBase build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CursorPaginationBase, CursorPaginationBase>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CursorPaginationBase, CursorPaginationBase>,
              CursorPaginationBase,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
