import 'package:actual/common/repository/base_repository.dart';
import 'package:actual/common/secure_storage/secure_storage.dart';
import 'package:actual/common/utils/data_utils.dart';
import 'package:actual/user/repository/auth_repository.dart';
import 'package:actual/user/repository/user_me_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../common/const/data.dart';
import '../event/auth_event.dart';
import '../model/user_model.dart';

part 'user_me_provider.g.dart';

@riverpod
class UserMeStateNotifier extends _$UserMeStateNotifier
    implements BaseRepository<UserMeRepository> {
  @override
  UserMeRepository get repository => ref.watch(userMeRepositoryProvider);

  AuthRepository get authRepository => ref.watch(authRepositoryProvider);

  FlutterSecureStorage get storage => ref.watch(secureStorageProvider);

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    await getMe();
  }

  @override
  UserModelBase? build() {
    final subscription = authEventController.stream.listen((event) {
      if (event == AuthEvent.logout) {
        logout(); // 기존 logout() 그대로 재사용
      }
    });

    // Provider가 dispose될 때 구독도 해제
    ref.onDispose(() => subscription.cancel());

    return UserModelLoading();
  }

  Future<void> getMe() async {
    final refreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
    final accessToken = await storage.read(key: ACCESS_TOKEN_KEY);

    if (refreshToken == null || accessToken == null) {
      state = null;
      return;
    }

    final resp = await repository.getMe();

    state = resp;
  }

  Future<UserModelBase> login({
    required String username,
    required String password,
  }) async {
    try {
      state = UserModelLoading();
      final serialized = DataUtils.plainToBase64('$username:$password');
      final resp = await authRepository.login('Basic $serialized');

      await storage.write(key: REFRESH_TOKEN_KEY, value: resp.refreshToken);
      await storage.write(key: ACCESS_TOKEN_KEY, value: resp.accessToken);

      final userResponse = await repository.getMe();

      state = userResponse;

      return userResponse;
    } catch (e, stack) {
      print(e);
      print(stack);
      state = UserModelError(message: '로그인에 실패했습니다.');

      return Future.value(state);
    }
  }

  Future<void> logout() async {
    state = null;

    await Future.wait([
      storage.delete(key: REFRESH_TOKEN_KEY),
      storage.delete(key: ACCESS_TOKEN_KEY),
    ]);
  }
}
