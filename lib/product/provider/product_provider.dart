
import 'package:actual/common/model/cursor_pagination_model.dart';
import 'package:actual/common/provider/pagination_mixin.dart';
import 'package:actual/common/repository/base_pagination_repository.dart';
import 'package:actual/product/model/product_model.dart';
import 'package:actual/product/repository/product_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_provider.g.dart';

@Riverpod(keepAlive: true)
class ProductStateNotifier extends _$ProductStateNotifier with PaginationMixin<ProductModel> {
  @override
  ProductRepository get repository =>
      ref.watch(productRepositoryProvider);

  @override
  CursorPaginationBase build() {
    return CursorPaginationLoading();
  }

}