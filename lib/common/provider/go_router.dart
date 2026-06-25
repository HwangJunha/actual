import 'package:actual/user/provider/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../user/provider/user_me_provider.dart';
import '../route/routes.dart';

part 'go_router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  // user 상태 변경 시 provider 재생성
  ref.watch(userMeStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    routes: routes,
    redirect: (context, state) {
      return ref.read(
        redirectProvider(state),
      );
    },
  );
}
