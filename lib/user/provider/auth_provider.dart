import 'package:actual/restaurant/view/restaurant_detail_screen.dart';
import 'package:actual/user/provider/user_me_provider.dart';
import 'package:actual/user/view/login_screen.dart';
import 'package:actual/user/view/splash_screen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:go_router/go_router.dart';
import '../../common/const/data.dart';
import '../../common/secure_storage/secure_storage.dart';
import '../../common/view/root_tab.dart';
import '../model/user_model.dart';

part 'auth_provider.g.dart';


@riverpod
String? redirect(Ref ref, GoRouterState state) {
  final user = ref.watch(userMeStateProvider);

  final loggingIn = state.matchedLocation == '/login';
  final splashing = state.matchedLocation == '/splash';

  // 로딩중
  if (user is UserModelLoading) {
    return splashing ? null : '/splash';
  }

  // 로그인 안됨
  if (user == null) {
    return loggingIn ? null : '/login';
  }

  // 로그인 성공
  if (user is UserModel) {
    if (loggingIn || splashing) {
      return '/';
    }

    return null;
  }

  // 에러
  if (user is UserModelError) {
    return loggingIn ? null : '/login';
  }

  return null;
}