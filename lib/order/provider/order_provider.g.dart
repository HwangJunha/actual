// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrderStateNotifier)
final orderStateProvider = OrderStateNotifierProvider._();

final class OrderStateNotifierProvider
    extends $NotifierProvider<OrderStateNotifier, CursorPaginationBase> {
  OrderStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderStateNotifierHash();

  @$internal
  @override
  OrderStateNotifier create() => OrderStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CursorPaginationBase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CursorPaginationBase>(value),
    );
  }
}

String _$orderStateNotifierHash() =>
    r'6aaaaf5d07976548370af547369defaccca581d6';

abstract class _$OrderStateNotifier extends $Notifier<CursorPaginationBase> {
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
