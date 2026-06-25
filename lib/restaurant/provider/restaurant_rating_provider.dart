

import 'package:actual/restaurant/repository/restaurant_rating_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../common/model/cursor_pagination_model.dart';
import '../../common/provider/pagination_mixin.dart';
import '../../common/repository/base_pagination_repository.dart';
import '../../rating/model/rating_model.dart';

part 'restaurant_rating_provider.g.dart';

@Riverpod(keepAlive: true)
class RestaurantRatingStateNotifier extends _$RestaurantRatingStateNotifier with PaginationMixin<RatingModel>{

  @override
  RestaurantRatingRepository get repository =>
      ref.watch(restaurantRatingRepositoryProvider(id: id));

  @override
  CursorPaginationBase build({required String id}){
    return CursorPaginationLoading();
  }

}