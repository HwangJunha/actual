import 'package:actual/common/provider/pagination_mixin.dart';
import 'package:actual/common/repository/base_pagination_repository.dart';
import 'package:actual/order/model/post_order_body.dart';
import 'package:actual/order/repository/order_repository.dart';
import 'package:actual/user/provider/basket_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../common/model/cursor_pagination_model.dart';
import '../model/order_model.dart';

part 'order_provider.g.dart';

@Riverpod(keepAlive: true)
class OrderStateNotifier extends _$OrderStateNotifier with PaginationMixin<OrderModel> {

  @override
  OrderRepository get repository => ref.watch(orderRepositoryProvider);

  @override
  CursorPaginationBase build() {
    return CursorPaginationLoading();
  }

  Future<bool> postOrder() async {
    try{
      final uuid = Uuid();
      final id = uuid.v4();
      final state = ref.read(basketStateProvider);
      final resp = await repository.postOrder(
        body: PostOrderBody(
          id: id,
          products: state
              .map(
                (e) =>
                PostOrderBodyProduct(productId: e.product.id, count: e.count),
          )
              .toList(),
          totalPrice: state.fold<int>(0, (p, n) => p + n.count * n.product.price),
          createdAt: DateTime.now().toString(),
        ),
      );
      return true;
    }catch(e){
      return false;
    }
  }
}
