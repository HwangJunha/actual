import 'package:actual/common/component/pagination_list_view.dart';
import 'package:actual/restaurant/component/restaurant_card.dart';
import 'package:actual/restaurant/provider/restaurant_provider.dart';
import 'package:actual/restaurant/view/restaurant_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';


class RestaurantScreen extends ConsumerStatefulWidget {
  const RestaurantScreen({super.key});

  @override
  ConsumerState<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends ConsumerState<RestaurantScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(restaurantStateProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restaurantStateProvider);
    final notifier = ref.watch(restaurantStateProvider.notifier);

    return PaginationListView(state: state, notifier: notifier, itemBuilder: <RestaurantModel>(_, index, model){
      return GestureDetector(
        onTap: () {
          context.goNamed(RestaurantDetailScreen.routeName, pathParameters: {
            'rid' : model.id
          });
        },
        child: RestaurantCard.fromModel(model: model),
      );
    });
  }
}
