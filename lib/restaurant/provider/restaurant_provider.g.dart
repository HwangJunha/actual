// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(restaurantDetail)
final restaurantDetailProvider = RestaurantDetailFamily._();

final class RestaurantDetailProvider
    extends
        $FunctionalProvider<
          RestaurantModel?,
          RestaurantModel?,
          RestaurantModel?
        >
    with $Provider<RestaurantModel?> {
  RestaurantDetailProvider._({
    required RestaurantDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'restaurantDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$restaurantDetailHash();

  @override
  String toString() {
    return r'restaurantDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<RestaurantModel?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RestaurantModel? create(Ref ref) {
    final argument = this.argument as String;
    return restaurantDetail(ref, id: argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestaurantModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestaurantModel?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RestaurantDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$restaurantDetailHash() => r'c738fc4240d858afc74331fa1095419f5ae3465d';

final class RestaurantDetailFamily extends $Family
    with $FunctionalFamilyOverride<RestaurantModel?, String> {
  RestaurantDetailFamily._()
    : super(
        retry: null,
        name: r'restaurantDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RestaurantDetailProvider call({required String id}) =>
      RestaurantDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'restaurantDetailProvider';
}

@ProviderFor(RestaurantStateNotifier)
final restaurantStateProvider = RestaurantStateNotifierProvider._();

final class RestaurantStateNotifierProvider
    extends $NotifierProvider<RestaurantStateNotifier, CursorPaginationBase> {
  RestaurantStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restaurantStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restaurantStateNotifierHash();

  @$internal
  @override
  RestaurantStateNotifier create() => RestaurantStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CursorPaginationBase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CursorPaginationBase>(value),
    );
  }
}

String _$restaurantStateNotifierHash() =>
    r'753c614f9ec4fe0bf8c0165dabfad01b0edb768c';

abstract class _$RestaurantStateNotifier
    extends $Notifier<CursorPaginationBase> {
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
