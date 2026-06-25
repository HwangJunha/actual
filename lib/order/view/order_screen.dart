import 'package:actual/common/component/pagination_list_view.dart';
import 'package:actual/order/provider/order_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../component/order_card.dart';
import '../model/order_model.dart';

class OrderScreen extends ConsumerStatefulWidget {
  const OrderScreen({super.key});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orderStateProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderStateProvider);
    final notifier = ref.watch(orderStateProvider.notifier);


    return PaginationListView<OrderModel>(
      state: state,
      notifier: notifier,
      itemBuilder: (_, index, model){
        return OrderCard.fromModel(model: model);
      },
    );
  }
}
