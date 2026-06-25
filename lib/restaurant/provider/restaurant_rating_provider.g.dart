// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_rating_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RestaurantRatingStateNotifier)
final restaurantRatingStateProvider = RestaurantRatingStateNotifierFamily._();

final class RestaurantRatingStateNotifierProvider
    extends
        $NotifierProvider<RestaurantRatingStateNotifier, CursorPaginationBase> {
  RestaurantRatingStateNotifierProvider._({
    required RestaurantRatingStateNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'restaurantRatingStateProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$restaurantRatingStateNotifierHash();

  @override
  String toString() {
    return r'restaurantRatingStateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RestaurantRatingStateNotifier create() => RestaurantRatingStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CursorPaginationBase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CursorPaginationBase>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RestaurantRatingStateNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$restaurantRatingStateNotifierHash() =>
    r'52520751525b79e92c88b1a1e02d4cfa55babe89';

final class RestaurantRatingStateNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          RestaurantRatingStateNotifier,
          CursorPaginationBase,
          CursorPaginationBase,
          CursorPaginationBase,
          String
        > {
  RestaurantRatingStateNotifierFamily._()
    : super(
        retry: null,
        name: r'restaurantRatingStateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  RestaurantRatingStateNotifierProvider call({required String id}) =>
      RestaurantRatingStateNotifierProvider._(argument: id, from: this);

  @override
  String toString() => r'restaurantRatingStateProvider';
}

abstract class _$RestaurantRatingStateNotifier
    extends $Notifier<CursorPaginationBase> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  CursorPaginationBase build({required String id});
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
    return element.handleCreate(ref, () => build(id: _$args));
  }
}
