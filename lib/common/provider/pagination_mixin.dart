
import 'package:actual/common/provider/pagination_notifier.dart';
import 'package:debounce_throttle/debounce_throttle.dart';

import '../model/cursor_pagination_model.dart';
import '../model/pagination_params.dart';
import 'package:actual/common/repository/base_pagination_repository.dart';
import 'package:actual/common/model/model_with_id.dart';

import '../repository/base_repository.dart';

class _PaginationInfo{
  final int fetchCount;
  final bool fetchMore;
  final bool forceRefetch;

  _PaginationInfo({this.fetchCount = 20, this.fetchMore = false, this.forceRefetch = false});
}

mixin PaginationMixin<T extends IModelWIthId> implements PaginationNotifier, BaseRepository<IBasePaginationRepository<T>> {

  IBasePaginationRepository<T> get repository;
  CursorPaginationBase get state;
  set state(CursorPaginationBase value);
  bool _initialized = false;

  final paginationThrottle = Throttle(
    Duration(seconds: 3),
    initialValue: _PaginationInfo(),
    checkEquality: false,
  );


  void initialize() {
    if (_initialized) return;
    _initialized = true;
    paginate();
    paginationThrottle.values.listen((state){
      _throttledPagination(state);
    });
  }

  Future<void> paginate({
    int fetchCount = 20,
    bool fetchMore = false,
    bool forceRefetch = false,
  }) async {

    paginationThrottle.setValue(_PaginationInfo(
      fetchCount: fetchCount,
      fetchMore: fetchMore,
      forceRefetch: forceRefetch,
    ));
  }

  _throttledPagination(_PaginationInfo info) async{
    final fetchCount = info.fetchCount;
    final forceRefetch = info.forceRefetch;
    final fetchMore = info.fetchMore;

    try {
      if (state is CursorPagination<T> && !forceRefetch) {
        final pState = state as CursorPagination<T>;
        if (!pState.meta.hasMore) return;
      }

      final isLoading = state is CursorPaginationLoading;
      final isRefetching = state is CursorPaginationRefetching<T>;
      final isFetchingMore = state is CursorPaginationFetchingMore<T>;

      if (fetchMore && (isLoading || isFetchingMore || isRefetching)) return;

      PaginationParams paginationParams = PaginationParams(count: fetchCount);

      if (fetchMore) {
        final pState = state as CursorPagination<T>;
        state = CursorPaginationFetchingMore<T>(
          meta: pState.meta,
          data: pState.data,
        );
        paginationParams = paginationParams.copyWith(after: pState.data.last.id);
      } else {
        if (state is CursorPagination<T> && !forceRefetch) {
          final pState = state as CursorPagination<T>;
          state = CursorPaginationRefetching<T>(meta: pState.meta, data: pState.data);
        } else {
          state = CursorPaginationLoading();
        }
      }

      final resp = await repository.paginate(paginationParams: paginationParams);

      if (state is CursorPaginationFetchingMore<T>) {
        final pState = state as CursorPaginationFetchingMore<T>;
        state = resp.copyWith(
            data: [
              ...pState.data,
              ...resp.data,
            ]
        );
      } else {
        state = resp;
      }
    } catch (e, stack) {
      print(e);
      print(stack);
      state = CursorPaginationError(message: '데이터를 가져오지 못했습니다.');
    }
  }
}