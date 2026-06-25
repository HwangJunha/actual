import 'package:actual/common/provider/pagination_mixin.dart';
import 'package:actual/restaurant/repository/restaurant_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../common/model/cursor_pagination_model.dart';
import '../../common/model/pagination_params.dart';
import '../../common/repository/base_pagination_repository.dart';
import '../model/restaurant_model.dart';
import 'package:collection/collection.dart';

part 'restaurant_provider.g.dart';

@riverpod
RestaurantModel? restaurantDetail(Ref ref, {required String id}) {
  final state = ref.watch(restaurantStateProvider);

  if (state is! CursorPagination) {
    return null;
  }
  return state.data.firstWhereOrNull((element) => element.id == id);
}

@Riverpod(keepAlive: true)
class RestaurantStateNotifier extends _$RestaurantStateNotifier
    with PaginationMixin<RestaurantModel> {
  @override
  RestaurantRepository get repository =>
      ref.watch(restaurantRepositoryProvider);

  @override
  CursorPaginationBase build() {
    return CursorPaginationLoading();
  }

  getDetail({required String id}) async {
    // 만약에 아직 데이터가 하나도 없는 상태라면 (CursorPagination이 아니라면)
    // 데이터를 가져오는 시도를 한다
    if (state is! CursorPagination) {
      await super.paginate();
    }

    // state가 CursorPagination이 아닐때 리턴
    if (state is! CursorPagination) {
      return;
    }

    final pState = state as CursorPagination;

    final repository = ref.read(restaurantRepositoryProvider);

    final resp = await repository.getRestaurantDetail(id: id);

    if (pState.data.where((e) => e.id == id).isEmpty) {
      state = pState.copyWith(
        data: <RestaurantModel>[
          ...pState.data,
          resp,
        ]
      );
    } else {
      state = pState.copyWith(
        data: pState.data
            .map<RestaurantModel>((e) => e.id == id ? resp : e)
            .toList(),
      );
    }
  }
}
