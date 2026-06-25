import 'package:flutter/material.dart';

import '../provider/pagination_mixin.dart';
import '../provider/pagination_notifier.dart';

class PaginationUtils {
  static void paginate({required ScrollController controller, required PaginationNotifier provider}){
    //현재 위치가 최대 길이보다 조금 덜 되는 위치까지 왔다면

    if(controller.offset > controller.position.maxScrollExtent - 300){
      provider.paginate(
        fetchMore: true,
      );
    }
  }
}